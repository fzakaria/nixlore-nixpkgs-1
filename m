From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Wed, 18 Jun 2025 05:04:55 +0000
Message-ID: <417684.c2982698567@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982698567
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This previous command is failing, it just isn't printing anything.

```console
[robotica@brian:~]$ nix-shell -p "python3.withPackages (ps: [ ps.onnxruntime ] )" --command "python3 -c 'import onnxruntime'" || echo $?
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
132
```

Think this is the upstream bug: https://github.com/microsoft/onnxruntime/pull/23978
