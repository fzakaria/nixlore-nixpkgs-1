From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 20 Jul 2025 18:46:39 +0000
Message-ID: <262427.c3094701756@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3094701756
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit strange, cause it works for me on my M4 Mac Studio, both with and without sandbox:

```
❯ nix build --print-out-paths "github:nixos/nixpkgs/refs/pull/262427/merge#homebridge-config-ui-x"
/nix/store/j7i1p4hzbmk1v1p231k9nfv3pdc3dyaw-homebridge-config-ui-x-4.78.1
```

```
❯ sudo nix build --sandbox --print-out-paths "github:nixos/nixpkgs/refs/pull/262427/merge#homebridge-config-ui-x"
warning: $HOME ('/Users/fmoda3') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
/nix/store/j7i1p4hzbmk1v1p231k9nfv3pdc3dyaw-homebridge-config-ui-x-4.78.1
```

Might be a difference between a physical machine and a VM?

I believe what is meant to happen, is that the `node-pty-multiarch` library is supposed to detect and download a prebuilt binary to use for macos (hence making config cache writeable), and maybe it falls back to attempt a compile on VMs?

The same workaround is used here, which presumably works: https://github.com/NixOS/nixpkgs/blob/0847fffe35483af007f1c359e0585d05bb7adb55/pkgs/by-name/in/inshellisense/package.nix#L22

I'm personally not opposed to marking darwin as broken, as I don't deploy homebridge to a darwin machine, but others above seemed interested (someone could try to fix it in a follow up PR though)
