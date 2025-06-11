From: "suasuasuasuasua" <suasuasuasuasua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ytdl-sub: init module
Date: Wed, 11 Jun 2025 18:28:38 +0000
Message-ID: <369990.c2963786758@nixpkgs.nixlore.dev>
In-Reply-To: <369990@nixpkgs.nixlore.dev>
References: <369990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369990#issuecomment-2963786758
X-GitHub-Login: suasuasuasuasua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I have a question about the working directory part of the systemd script. I'm trying to save to a different drive (/zshare/media/music) instead of the default (/var/lib/ytdl-sub). 

I've tried to set the music directory to /zshare/media/music, but I get an error about a read-only file system. I have also made sure to set the user and group to "samba" which owns that drive.

```nix
subscriptions = {
  "__preset__".overrides = {
    music_directory = "/zshare/media/music";
  };
  "YouTube Releases" = {
    # ...
  };
};
```

![image](https://github.com/user-attachments/assets/c5149104-4cc4-4780-b1c8-cac233181ff3)

(Sorry on mobile right now)

Would changing that working directory fix that issue? Have you run into a similar issue?

I appreciate any help.
