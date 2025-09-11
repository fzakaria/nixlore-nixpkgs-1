From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghidra: no ghidragdb in Python path with `ghidra.withExtensions`
Date: Thu, 11 Sep 2025 22:21:29 +0000
Message-ID: <393241.c3282814547@nixpkgs.nixlore.dev>
In-Reply-To: <393241@nixpkgs.nixlore.dev>
References: <393241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393241#issuecomment-3282814547
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be easier to fix in the existing `programs.ghidra.gdb` infrastructure

I added the following to the gdbinit file it sets up in `programs/ghidra.nix`

```
"gdb/gdbinit.d/ghidra-modules.gdb".text = with pkgs.python3.pkgs; ''
  python
  ....
  sys.path.append("${cfg.package}/lib/ghidra/Ghidra/Debug/Debugger-agent-gdb/pypkg/src")
  sys.path.append("${cfg.package}/lib/ghidra/Ghidra/Debug/Debugger-rmi-trace/pypkg/src")
  end
'';
```

this causes the python sys.path to always be set up correctly within gdb, even if ghidra's launch script passes in a garbage pythonpath 

(this might need to be changed slightly as my personal packaging for ghidra has diverged from nixpkgs)
