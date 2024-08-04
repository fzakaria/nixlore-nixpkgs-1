From: "danbulant" <danbulant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Sun, 04 Aug 2024 09:47:03 +0000
Message-ID: <327891.rc1703136431@nixpkgs.nixlore.dev>
In-Reply-To: <327891.rc1702737177@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.rc1702737177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1703136431
X-GitHub-Login: danbulant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D -m0755 udev-block-notify $out/bin/udev-block-notify
> +    install -D -m0644 systemd/udev-block-notify.service $out/lib/systemd/user/udev-block-notify.service
> +
> +    substituteInPlace systemd/udev-block-notify.service \

I missed that, sorry
