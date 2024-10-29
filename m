From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno-chainsaw: 0.2.8 -> 0.2.11
Date: Tue, 29 Oct 2024 21:39:18 +0000
Message-ID: <352203.rc1821563838@nixpkgs.nixlore.dev>
In-Reply-To: <352203.patch.a8e0baa36e32@nixpkgs.nixlore.dev>
References: <352203@nixpkgs.nixlore.dev> <352203.patch.a8e0baa36e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352203#discussion_r1821563838
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -11,23 +11,23 @@
> [...]
> +
> +  subPackages = [ "." ];
>  
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
> -    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"

It seems these extraneous values have been specified since [the beginning](https://github.com/NixOS/nixpkgs/pull/292144), although chainsaw has used [runtime/debug](https://pkg.go.dev/runtime/debug#BuildInfo) since at least v0.1.7 (see: https://github.com/kyverno/chainsaw/blob/v0.1.7/pkg/version/version.go)
