From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Sun, 18 Aug 2024 13:48:52 +0000
Message-ID: <335607.rc1720982167@nixpkgs.nixlore.dev>
In-Reply-To: <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev> <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#discussion_r1720982167
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beidconnect/package.nix b/pkgs/by-name/be/beidconnect/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      $out/native-messaging-hosts/mozilla/ \
> +
> +    install ./linux/beidconnect $out/bin
> +    $out/bin/beidconnect -setup \
> +      $out/bin \
> +      $out/native-messaging-hosts/chromium \
> +      $out/native-messaging-hosts/mozilla
> +  '';

If you apply my `sourceRoot` suggestion, the `install ./linux/beidconnect $out/bin` part of this is redundant; the additional steps can go in a `postInstall` hook.
