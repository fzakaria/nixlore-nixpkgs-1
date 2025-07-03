From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 12:56:55 +0000
Message-ID: <406725.rc2182718822@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182380437@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182380437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182718822
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +    sed -i "s|$old_ovpn_path|$new_ovpn_path|" daemon/vpn/openvpn/config.go
> +  '';
> +
> +  ldflags = [
> +    "-X main.Environment=prod"
> +    "-X main.Hash=${finalAttrs.version}"
> +    # changing the salt would result in nordvpnd crash for existing users
> +    "-X main.Salt=e91c1fee12f64ba7a12130a55d5d1d59"

How did you end up with `e91c1fee12f64ba7a12130a55d5d1d59`? Upstream seems to use `f1nd1ngn3m0`.

Given the whole thing did not make sense to me I took a look at what they are doing with it. In the 4.0.0 release it seems to have 2 usages:
* to "obfuscate" a device ID which is useless since the value is static (and a HMAC construction would have been a better fit for that) https://github.com/NordSecurity/nordvpn-linux/blob/919fc28253c3ad802403ea156ea511ab2d131e40/cmd/daemon/main.go#L290
* it is involved when dealing with the encryption of configuration files https://github.com/NordSecurity/nordvpn-linux/blob/4.0.0/config/manager.go and https://github.com/NordSecurity/nordvpn-linux/blob/4.0.0/internal/crypto.go

As one would expect with the static salt value, the encryption of configuration files is security theater with broken cryptography usages.

On fresh install to encrypt the configuration they first generate a passphrase, encrypt it using the salt as the key and save it. Once that is done they can encrypt the configuration using the generated passphrase.
When they need to open an existing configuration, they first look for the saved encrypted passphrase, decrypt it with the salt and then use the passphrase to decrypt the configuration.
I'm not sure what's the threat model here seems it seems unlikely that an attacker with the ability to capture the encrypted configuration file could not also capture the encrypted configuration file.

Even without considering the threat model, the way cryptography is being used is not something I would expect to find in any software and even less in one putting "privacy" in the center of the business model and relying extensively on cryptography to do its job. Yes that is not the code used to mount the tunnels but this is the sort of thing that is CVE worthy.

To explain a bit more:
The code generating the passphrase does not rely on CSRNG but it is seeded from the current time. That is a relatively small space to bruteforce especially since it is not unlikely that an attacker would have a rough idea of the creation date and/or modification time of the configuration file.

https://github.com/NordSecurity/nordvpn-linux/blob/919fc28253c3ad802403ea156ea511ab2d131e40/config/manager.go#L287-L298

To encrypt the content they are relying on internal minimal library using AES GCM. However they are using MD5 as a key derivation function which is not meant for this usage (and well in 2025 MD5 as no place to be used in a cryptography-related context).

https://github.com/NordSecurity/nordvpn-linux/blob/4.0.0/internal/crypto.go#L13-L18

I suppose the KDF being used is not really that important since anyway they are using either a publicly known key or key generated with a cryptographically weak number generator.

I would have expected better practices for this kind of software.
