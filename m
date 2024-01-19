From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't add paths to XDG_DATA_DIRS before /run/current-system/sw/share
Date: Fri, 19 Jan 2024 15:30:12 +0000
Message-ID: <282076.c1900632134@nixpkgs.nixlore.dev>
In-Reply-To: <282076@nixpkgs.nixlore.dev>
References: <282076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282076#issuecomment-1900632134
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all code like

```sh
export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS
```

should be changed to

```sh
export XDG_DATA_DIRS=$XDG_DATA_DIRS:${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
```

to avoid this bug.
