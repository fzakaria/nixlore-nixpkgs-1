From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkminer: 2.8 -> 3.0, .NET 6 -> .NET 8, refactor
Date: Sun, 06 Jul 2025 18:47:22 +0000
Message-ID: <422877.rc2188516382@nixpkgs.nixlore.dev>
In-Reply-To: <422877.rc2188513746@nixpkgs.nixlore.dev>
References: <422877@nixpkgs.nixlore.dev> <422877.rc2188513746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422877#discussion_r2188516382
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
> @@ -1,39 +1,37 @@
> [...]
> -    sha256 = "1n2312acq5rq0jizlcfk0crslx3wgcsd836p47nk3pnapzw0cqvv";
> -  };
> +  src =
> +    let
> +      version' = lib.replaceString "." "-" version;
> +    in
> +    fetchzip {
> +      # Upstream does not provide versioned releases, a mirror has been uploaded

I tried to save the webpage, but the download button didn't work: try clicking on it at https://web.archive.org/web/20241216220411/https://www.netresec.com/?page=NetworkMinerSourceCode

This is because the site works in a weird way, the download link only downloads the file if a header is present, otherwise it redirects to the website with the download button:
```console
~ ❯ curl 'https://www.netresec.com/?download=NetworkMiner_source' -H 'Referer: foo' --output NetworkMiner_3-0_source.zip 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 3650k  100 3650k    0     0  5617k      0 --:--:-- --:--:-- --:--:-- 5615k
~ ❯ du -h NetworkMiner_3-0_source.zip                                                                                   
3.6M	NetworkMiner_3-0_source.zip
~ ❯ curl 'https://www.netresec.com/?download=NetworkMiner_source' --output NetworkMiner_3-0_source.zip   
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   170  100   170    0     0   2444      0 --:--:-- --:--:-- --:--:--  2463
~ ❯ du -h NetworkMiner_3-0_source.zip                                                                 
4.0K	NetworkMiner_3-0_source.zip
```
