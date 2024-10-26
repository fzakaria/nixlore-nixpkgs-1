From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform documentation for the new Darwin SDK pattern
Date: Sat, 26 Oct 2024 00:52:45 +0000
Message-ID: <350395.rc1817479511@nixpkgs.nixlore.dev>
In-Reply-To: <350395.rc1812327950@nixpkgs.nixlore.dev>
References: <350395@nixpkgs.nixlore.dev> <350395.rc1812327950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350395#discussion_r1817479511
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -46,22 +46,195 @@ Some common issues when packaging software for Darwin:
> [...]
>      # ...
> +    nativeBuildInputs = [ bison ];
> +    buildCommand = ''
> +      xcrun bison foo.y # produces foo.tab.c
> +      # ...
> +    '';
> +  }
> +  ```

Given that the previous recommendation was to modify the build process to remove uses of `xcrun`, I think it’s important to call out that that is no longer necessary to do that. For those who want to argue that it is, the documentation provides an authoritative answer that it is not.
