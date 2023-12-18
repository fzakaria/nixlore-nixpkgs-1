From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rescrobbled: init at 0.7.1
Date: Mon, 18 Dec 2023 16:24:18 +0000
Message-ID: <274553.rc1430374741@nixpkgs.nixlore.dev>
In-Reply-To: <274553.patch.01bc4d1e857f@nixpkgs.nixlore.dev>
References: <274553@nixpkgs.nixlore.dev> <274553.patch.01bc4d1e857f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274553#discussion_r1430374741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescrobbled/package.nix b/pkgs/by-name/re/rescrobbled/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    substituteInPlace rescrobbled.service --replace '%h/.cargo/bin/rescrobbled' "$out/bin/rescrobbled"
> +    install -Dm644 rescrobbled.service -t "$out/share/systemd/user"
> +  '';
> +
> +  meta = with lib; {
> +    description = "MPRIS music scrobbler daemon";
> +    homepage = "https://github.com/InputUsername/rescrobbled";
> +    license = licenses.gpl3Only;

https://github.com/InputUsername/rescrobbled/blob/d9837ad4ddbe4f77a06c4f8a697d7d6df858e414/src/main.rs#L7-L8
