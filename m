From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:18:57 +0000
Message-ID: <417512.c2980155872@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980155872
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that is not taken into account is the artifact download, because it happens via the separate `artifactClient` and thus doesn't use the limiter. I'll look into that again, but I think it's not possible to share the octokit instance for both :/.

Yeah, both call `getOctokit` separately:

https://github.com/actions/github-script/blob/f28e40c7f34bde8b3046d885e986cb6290c5673b/src/main.ts#L56

https://github.com/actions/toolkit/blob/683703c1149439530dcee7b8c5dbbfeec4104368/packages/artifact/src/internal/download/download-artifact.ts#L131

And `getOctokit` creates new instances:

https://github.com/actions/toolkit/blob/683703c1149439530dcee7b8c5dbbfeec4104368/packages/github/src/github.ts#L15-L22

So, short of re-implementing the artifact download, those will run without the bottleneck.

> Yet another reason that suggests we ought to use an approach that doesn't need the artifact download... though I suppose downloading the diff is an equivalent number of requests.

I was about to say, that we'd still need to possibly download the map.. but that's a one-time artifact ahead of time. So yeah, this should be better. Getting the diff will probably be another single request - while downloading an artifact is at least two, I think even 3 requests. We already know about the artifact ID, but `actions/artifact` still does a find+get+download internally. (the main reason we're using it is, because I sure don't want to deal with downloading and extracting a zip-file)
