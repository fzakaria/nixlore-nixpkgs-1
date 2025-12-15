From: "kolypto" <kolypto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd NOT authorized for action: access_pcsc
Date: Mon, 15 Dec 2025 23:47:05 +0000
Message-ID: <290926.c3658072634@nixpkgs.nixlore.dev>
In-Reply-To: <290926@nixpkgs.nixlore.dev>
References: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926#issuecomment-3658072634
X-GitHub-Login: kolypto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution:

Save this to `/etc/polkit-1/rules.d/99-pcscd.rules`:

```
polkit.addRule(function(action, subject) {
    if (action.id == "org.debian.pcsc-lite.access_card") {
        return polkit.Result.YES;
    }
});
polkit.addRule(function(action, subject) {
    if (action.id == "org.debian.pcsc-lite.access_pcsc") {
        return polkit.Result.YES;
    }
});
```

And restart polkit:

```console
$ systemctl restart polkit.service
```
