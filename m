From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Tue, 25 Mar 2025 17:12:05 +0000
Message-ID: <386646.rc2012567950@nixpkgs.nixlore.dev>
In-Reply-To: <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.patch.9d1654b9816a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2012567950
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    repo = "EDMarketConnector";
> +    tag = "Release/${pkgVersion}";
> +    hash = "sha256-3ywu/EJdIsKqTN3uaA5F0tZK6tybl483Yiwqh7W4yCc=";
> +  };
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "EDMarketConnector";

I think its more "correct" to name it `E:D Market Connector` since this is the official name from the top of the application itself and the official desktop file.
https://github.com/EDCD/EDMarketConnector/blob/2f3f7262da81f4892972560822662e9205c7997c/io.edcd.EDMarketConnector.desktop#L6
![image](https://github.com/user-attachments/assets/28aa1789-42d8-496e-9e29-7e0b56b709ee)

For that matter, why even make a desktop item up here, when the original from the `src` is getting modified and also used in `installPhase`?
