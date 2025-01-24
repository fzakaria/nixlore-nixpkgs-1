From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Fri, 24 Jan 2025 11:05:09 +0000
Message-ID: <373461.c2612257676@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2612257676
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I need to fix the rerun python for this PR to be accepted? Or they are unrelated?

Unrelated. I didn't make myself very clear: I think this PR can be accepted as is. I only have this nit about forcing `analytics`, which is not a blocker.

> I need to add buildWebViewerFeatures to the input set, with a default value? And then it can easily be overriden?

Yes, but there's a can of worms I wouldn't like to force onto you. I'd suggest we just omit analytics instead.

Nonetheless, in place of `--features analytics,grpc,map_view` you could use `--features "${buildWebViewerFeatures// /,}"` to create the comma-delimited string (this gets a bit more complicated if we try to support `__structuredAttrs`). The python package (`rerun-sdk`) inherits a bunch of attributes from the pure rust package, it might be a good idea to ensure at bash level the variable isn't unset, e.g.: `buildWebViewerFeatures=${buildWebViewerFeatures:-grpc,map_view}`. The derivation can then set `buildWebViewerFeatures = [ ... ]` as a list of strings, including in `.overrideAttrs`
