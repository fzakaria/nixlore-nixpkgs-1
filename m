From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/distccd: enabling the `zeroconf` option causes the service to fail
Date: Fri, 21 Feb 2025 11:04:47 +0000
Message-ID: <383780.c2674256064@nixpkgs.nixlore.dev>
In-Reply-To: <383780@nixpkgs.nixlore.dev>
References: <383780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383780#issuecomment-2674256064
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the workaround seems not enough, this is what I am getting in the logs:
```
Feb 21 11:15:29 ce2 systemd[1]: Started Distributed C, C++ and Objective-C compiler.
Feb 21 11:15:29 ce2 ayiy85aq8yrp3005xprpswp95m6vc50x-start-distccd[7866]: sh: line 1: cc: command not found
Feb 21 11:15:29 ce2 distccd[7865]: (read_string_from_popen) CRITICAL! Failed to read string from C compiler.
Feb 21 11:15:29 ce2 ayiy85aq8yrp3005xprpswp95m6vc50x-start-distccd[7869]: sh: line 1: cc: command not found
Feb 21 11:15:29 ce2 distccd[7865]: (read_string_from_popen) CRITICAL! Failed to read string from C compiler.
Feb 21 11:15:29 ce2 distccd[7865]: (register_stuff) Warning: Failed to determine CC version, not registering DNS-SD service subtype!
```

I have tried adding this but it doesn't seem to be enough:
```
  systemd.services.distccd.path = [pkgs.stdenv.cc];
```
However this worked:
```
    systemd.services.distccd.environment.DISTCCD_PATH = builtins.concatStringsSep ":" ["${pkgs.gcc}/bin"];
```
