From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 06:25:57 +0000
Message-ID: <289684.c1951784071@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951784071
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The calibre bootstrap step is just a meta-step that does a few things:
- it runs a pre-step action to clone the translations repository
- it runs the following steps: build iso639 iso3166 translations gui resources cacerts recent_uas

So, you can just run the "build iso639 iso3166 translations gui resources cacerts recent_uas" steps directly and skip patching out the bootstrap step to avoid the clone.

You can also skip all steps other than "build gui resources" since you are not patching those anyway (normally to install calibre from source you run "build gui" and the resources are prebuilt, but if you are patching the resources then you need to regenerate them).
