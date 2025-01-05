From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Build remote server
Date: Sun, 05 Jan 2025 19:33:31 +0000
Message-ID: <366966.c2571728753@nixpkgs.nixlore.dev>
In-Reply-To: <366966@nixpkgs.nixlore.dev>
References: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966#issuecomment-2571728753
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the version need to be the same?

I think roughly yes (it's a changing protocol in between after all) but that's a problem a distro can't do much about.

Zed has an option to copy the zed-server executable from the source to target, so if that could be convinced to copy the locally-found zed server over, that should work.

```json
{
  "ssh_connections": [
    {
      "host": "foo",
      "upload_binary_over_ssh": true,
    },
  ],
}
```
