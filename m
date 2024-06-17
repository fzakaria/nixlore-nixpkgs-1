From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Mon, 17 Jun 2024 13:35:30 +0000
Message-ID: <316730.rc1642829728@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1642829728
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +            "$out/bin/asfa $cmd"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Avoid sending file attachments by uploading them via SSH to a remote site and sharing a publicly-accessible URL with non-guessable (hash-based) prefix instead";
> +    homepage = "https://github.com/obreitwi/asfa";
> +    changelog = "https://github.com/obreitwi/asfa/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/obreitwi/asfa/blob/${src.rev}/CHANGELOG.md";
```

It is more stable, since it works with hash-style commits.
