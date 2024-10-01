From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/repart-image: pass partition attrs to builder instead of JSON file
Date: Tue, 01 Oct 2024 09:03:10 +0000
Message-ID: <345524.rc1782408416@nixpkgs.nixlore.dev>
In-Reply-To: <345524.rc1782385025@nixpkgs.nixlore.dev>
References: <345524@nixpkgs.nixlore.dev> <345524.rc1782385025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345524#discussion_r1782408416
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -194,6 +193,24 @@ in
>                  chmod +w ${config.image.repart.imageFileBasename}.raw
>                '';
>  
> +              # replace "TBD" with the original roothash values
> +              preInstall = ''

The output from the intermediate image includes the hashes
```
<snip>
  "activity" : "create",
  "roothash" : "7c915215f4..............."
}
</snip>
```
but in the final image there is just the literal "TBD" string. I don't think repart tries to retrieve and match hashes for verity siblings again when the partitions are already pre-populated.
Output from the build of `finalImage` looks like this:
```
<snip>
  "activity" : "unchanged",
  "roothash" : "TBD"
}
</snip>
```
