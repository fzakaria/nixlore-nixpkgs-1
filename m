From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 13:57:14 +0000
Message-ID: <416808.c2976769460@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2976769460
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

Looks like [`downloadArtifact`](https://github.com/actions/toolkit/blob/main/packages/artifact/docs/generated/interfaces/ArtifactClient.md#downloadartifact) takes an optional second argument _`options`_, of type [`DownloadArtifactOptions`](https://github.com/actions/toolkit/blob/main/packages/artifact/docs/generated/interfaces/DownloadArtifactOptions.md) & [`FindOptions`](https://github.com/actions/toolkit/blob/main/packages/artifact/docs/generated/interfaces/FindOptions.md).

`DownloadArtifactOptions` has a [`path`](https://github.com/actions/toolkit/blob/main/packages/artifact/docs/generated/interfaces/DownloadArtifactOptions.md#path) property:

> ### path
> • `Optional` **path**: `string`
> Denotes where the artifact will be downloaded to. If not specified then the artifact is download to GITHUB_WORKSPACE

We should be able to use this to specify a unique name.
