From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system option internal does not propagate type submodule
Date: Mon, 06 Nov 2023 11:03:24 +0000
Message-ID: <265550.c1794569633@nixpkgs.nixlore.dev>
In-Reply-To: <265550@nixpkgs.nixlore.dev>
References: <265550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265550#issuecomment-1794569633
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, `visible` does propagate, and we have all the combinations this way.
Arguably the syntax should be simplified, but this is not something I wish to change. We should at least document this table:

| syntax \ visibility | self  | descendants  |
|---------------------|--------------|---------------------|
| `visible = false;`     | -           | -                  |
| `internal = true;`     | -           | :heavy_check_mark:                  |
| `visible = "shallow";` | :heavy_check_mark:            | -                  |
| _(none)_              | :heavy_check_mark:            | :heavy_check_mark:                   |
