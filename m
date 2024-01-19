From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:23:14 +0000
Message-ID: <281650.rc1459495259@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459495259
X-GitHub-Login: h7x4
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

Maybe you forgot to remove this while debugging?

```suggestion
```
