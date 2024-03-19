From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Tue, 19 Mar 2024 17:19:26 +0000
Message-ID: <295432.rc1530790809@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1946908591@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1946908591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1530790809
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    wrapProgram "$out/$name/bin/dita" \
> +      --prefix PATH : "${lib.makeBinPath [ jdk17 ]}" \
> +      --set-default JDK_HOME "$jdk17" \
> +      --set-default JAVA_HOME "$jdk17" \
> +      --set-default ANDROID_HOME "$jdk17"
> +
> +    ln -sf "$out/$name/bin/dita" "$out/bin/dita"

You could also take a little shortcut (i.e. you won’t need the symlink) by using `makeWrapper`:

```suggestion
    makeWrapper $out/$name/bin/dita $out/bin/dita \
      --prefix PATH : "${lib.makeBinPath [ jdk17 ]}"
```

Also, since the `dita` startup script uses `java` if one is in `PATH`, the environment variables are not actually needed.
