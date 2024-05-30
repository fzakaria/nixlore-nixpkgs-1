From: "mogeko" <mogeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: update and release packages by official release channels
Date: Thu, 30 May 2024 03:10:48 +0000
Message-ID: <315599.rc1619783491@nixpkgs.nixlore.dev>
In-Reply-To: <315599.rc1619378648@nixpkgs.nixlore.dev>
References: <315599@nixpkgs.nixlore.dev> <315599.rc1619378648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315599#discussion_r1619783491
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -1,79 +1,35 @@
> [...]
> +
> +  rke2_latest = common ((import ./latest/versions.nix) // {
> +    updateScript = [ ./update-script.sh "latest" ];
> +  }) extraArgs;
> +
> +  rke2_testing = common ((import ./testing/versions.nix) // {
> +    updateScript = [ ./update-script.sh "testing" ];
> +  }) extraArgs;

I don't think it's a good idea :raised_eyebrow:.

`rke2_testing` will point to the latest and most unstable version, which means it will usually be updated weekly. The update script will handle this without much intervention from people, but if we make an alias for it we will have to face a huge task.

On the other hand, in [the API of Release Channels](https://update.rke2.io/v1-release/channels), there is no **another** channel pointing to the version supported by `rke2_testing`.

```json
{
  "id": "testing",
  "type": "channel",
  "links": { "self": "https://update.rke2.io/v1-release/channels/testing" },
  "name": "testing",
  "latest": "v1.30.1-rc3+rke2r1",
  "latestRegexp": "-(alpha|beta|rc)"
}
```
