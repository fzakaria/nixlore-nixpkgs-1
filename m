From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Sun, 14 Jul 2024 19:22:52 +0000
Message-ID: <286503.c2227458360@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-2227458360
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the web package to edit the `config.json` makes sense. But if you are using a reverse proxy an easier option may be to just override that one URL with a hardcoded JSON file.

For nginx it would look something like this. (Not tested)

```nginx
location = /ui/config.json {
    try_files ${builtins.toFile "jellyfin-config.json" (builtins.toJSON {
        # ...
    })} =500;
}
```
