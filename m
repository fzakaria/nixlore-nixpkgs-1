From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Sun, 03 May 2026 16:26:50 +0000
Message-ID: <302688.c4366627567@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-4366627567
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Kerberos to log into machines at work. Those have home directories on NFSv4 with Kerberos, so I can't have passwordless login with SSH keys. Instead for passwordless login I obtain a Kerberos ticket on my local machine and use `GSSAPIAuthentication` to present that ticket to the server.

In my NixOS configuration I already set
```nix
{
  programs.mosh.package = pkgs.mosh.override {
    openssh = pkgs.opensshWithKerberos;
  };
  programs.ssh.package = pkgs.opensshWithKerberos;
}
```
which means that I am constantly building `mosh` from source again.

For `pass` I would need a full-blown nixpkgs overlay to replace the `openssh` dependency with a non-broken one. Right now, I always get to see

```console
$ pass git push
/home/henri/.ssh/config line 10: Unsupported option "gssapiauthentication"
/home/henri/.ssh/config line 11: Unsupported option "gssapidelegatecredentials"
Everything up-to-date
```

and that even though I use `IgnoreUnknown`, but I guess unknown ≠ unsupported.

```console
$ cat .ssh/config
Include ~/.ssh/config.d/*.conf

Host *
IgnoreUnknown GSSAPIAuthentication,GSSAPIDelegateCredentials
Compression yes
ControlMaster auto
ControlPath ~/.ssh/control-%L%h%p%r.sock
ControlPersist 600
ForwardX11 no
GSSAPIAuthentication yes
GSSAPIDelegateCredentials no
ServerAliveCountMax 3
ServerAliveInterval 300
```
