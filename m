From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-netns: init at 2.3.4
Date: Sun, 01 Sep 2024 13:00:33 +0000
Message-ID: <338770.rc1740100508@nixpkgs.nixlore.dev>
In-Reply-To: <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
References: <338770@nixpkgs.nixlore.dev> <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338770#discussion_r1740100508
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-netns/package.nix b/pkgs/by-name/wg/wg-netns/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  postInstall = ''
> +    install -m 600 -D extras/wg-netns@.service $out/lib/systemd/system/wg-netns@.service
> +    substituteInPlace $out/lib/systemd/system/wg-netns@.service \
> +      --replace "ExecStart=wg-netns" "ExecStart=$out/bin/wg-netns"
> +    substituteInPlace $out/lib/systemd/system/wg-netns@.service \
> +      --replace "ExecStop=wg-netns" "ExecStop=$out/bin/wg-netns"
> +
> +    install -m 755 -D extras/netns-publish.sh $out/bin/netns-publish.sh

```suggestion
    install -Dm755 extras/netns-publish.sh -t $out/bin
```
