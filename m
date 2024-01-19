From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:32:56 +0000
Message-ID: <281650.rc1459520434@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1459495259@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1459495259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459520434
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      --replace "\"base64\"" "\"${coreutils}/bin/base64\"" \
> +      --replace "\"gunzip\"" "\"${gzip}/bin/gunzip\""
> +    substituteInPlace src/appkey.rs \
> +      --replace secret-tool ${lib.getExe libsecret}
> +    substituteInPlace src/vpn.rs \
> +      --replace "arg(\"openvpn\")" "arg(\"${openvpn}/bin/openvpn\")" \
> +      --replace "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
> +    cat src/vpn.rs

Uhm. I noticed it and I thought I fixed it... maybe I forgot to push the change. Thank you.
