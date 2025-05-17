From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Sat, 17 May 2025 03:03:02 +0000
Message-ID: <406301.rc2093854854@nixpkgs.nixlore.dev>
In-Reply-To: <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev> <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#discussion_r2093854854
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/re.sonny.Eloquent \
> +      --set JAVA_HOME ${openjdk} \
> +      --prefix PATH : ${openjdk}/bin
> +  '';

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --set JAVA_HOME ${openjdk}
      --prefix PATH : ${openjdk}/bin
    )
  '';
```

Avoid:

```
=> ls -a ./results/eloquent-x86_64-linux/bin/
.  ..  re.sonny.Eloquent  .re.sonny.Eloquent-wrapped  .re.sonny.Eloquent-wrapped_  ..re.sonny.Eloquent-wrapped-wrapped
```

Test yourself
