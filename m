From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 18:13:06 +0000
Message-ID: <311811.rc1640189842@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632390268@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640189842
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf2odt/package.nix b/pkgs/by-name/pd/pdf2odt/package.nix
> @@ -49,6 +49,10 @@ resholve.mkDerivation rec {
>        imagemagick
>        zip
>      ];
> +    execer = [
> +      # zip can exec; confirmed 2 invocations in pdf2odt don't
> +      "cannot:${zip}/bin/zip"

In general, there's an open problem here about how to ~operationalize this kind of manual research by documenting what we looked at, what we found, and pinning ~assertions about the command(s) to the underlying source in a way that we can re-evaluate after updates that merit a fresh look. I imagined an advantage of keeping this stuff in the binlore repo was going to be having an obvious place to try to collect that knowledge, but I wasn't looking forward to figure out the right mix of automation/coupling to keep up with nixpkgs from there.

If the nixpkgs immune system doesn't reject this current override effort I'm thinking we might be able to figure out how to add passthru tests that assert knowledge about the underlying source for a CLI. I haven't put too much thought into that yet since it would be moot if this one's a nonstarter.
