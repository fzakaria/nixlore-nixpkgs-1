From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use epoch for layers and mtime
Date: Wed, 17 Jan 2024 13:30:15 +0000
Message-ID: <281443.rc1455568307@nixpkgs.nixlore.dev>
In-Reply-To: <281443.patch.cb9fe543b783@nixpkgs.nixlore.dev>
References: <281443@nixpkgs.nixlore.dev> <281443.patch.cb9fe543b783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281443#discussion_r1455568307
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -324,6 +324,7 @@ def main():
>        else datetime.fromisoformat(conf["created"])
>      )
>      mtime = int(created.timestamp())
> +    epoch = int(datetime.fromisoformat("1970-01-01T00:00:01Z").timestamp())

So isn't this always `1` then, or is the integer mtime secretly in local time?

Also, nitpick, this isn't the UNIX epoch start, but 1 second after. I'm not getting anything useful searching for "Nix epoch", and I suggest we do not define that term.

```suggestion
    epochPlus1 = int(datetime.fromisoformat("1970-01-01T00:00:01Z").timestamp())
```
