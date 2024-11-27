From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Wed, 27 Nov 2024 00:51:58 +0000
Message-ID: <359451.c2502363545@nixpkgs.nixlore.dev>
In-Reply-To: <359451@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#issuecomment-2502363545
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if using `substituteInPlace` is a good idea. (`${VAR}` and `$VAR` mean the same thing, but only one of them is replaced).

Good call; we shouldn't make assumptions about what style of variable substitution the script uses.

> I would probably either use `wrapProgram $out/lib/ant/bin --set ANT_HOME "..."` or just put `export ANT_HOME="..."` after the shebang in the script.

I elected to do the latter (wrapping a wrapper feels off); this now uses `sed` to set variables immediately after the shebang.

Here's what the `head` of the script looks like now:
```sh
#!/nix/store/87hyn1m866gw1xqbl57pv8ip69in20yl-bash-5.2p37/bin/sh
CLASSPATH=/nix/store/xwmayfx2fkh08xf4cl47bsi0abl8r7qw-ant-1.10.15/lib/ant/lib
ANT_HOME=/nix/store/xwmayfx2fkh08xf4cl47bsi0abl8r7qw-ant-1.10.15/lib/ant
JAVA_HOME=/nix/store/09qwxqsdiqky047adfd2qa9iz7ys088l-openjdk-21.0.5+11/lib/openjdk

# Licensed to the Apache Software Foundation (ASF) under one or more
# contributor license agreements.  See the NOTICE file distributed with
# this work for additional information regarding copyright ownership.
# The ASF licenses this file to You under the Apache License, Version 2.0
# (the "License"); you may not use this file except in compliance with
```
