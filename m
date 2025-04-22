From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra_3_0, cassandra_3_11: remove due to EOL
Date: Tue, 22 Apr 2025 08:08:18 +0000
Message-ID: <392377.rc2053574893@nixpkgs.nixlore.dev>
In-Reply-To: <392377.rc2053569605@nixpkgs.nixlore.dev>
References: <392377@nixpkgs.nixlore.dev> <392377.rc2053569605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392377#discussion_r2053574893
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -112,14 +104,12 @@ let
> [...]
> -    ]
> -    ++ optionals cfg.remoteJmx [
> -      "-Djava.rmi.server.hostname=${cfg.rpcAddress}"
> -    ]
> -    ++ optionals atLeast4 [
>        # Historically, we don't use a log dir, whereas the upstream scripts do
>        # expect this. We override those by providing our own -Xlog:gc flag.
>        "-Xlog:gc=warning,heap*=warning,age*=warning,safepoint=warning,promotion*=warning"

Also the NixOS tests break with an error related to this
```
cass0 # [    3.907775] cassandra[856]: [0.001s][error][logging] Error opening log file '/nix/store/cgwqpfna4mbf0bcwxg953v4v4qyipgw5-cassandra-4.1.8/bin/../logs/gc.log': No such file or directory
cass0 # [    3.908559] cassandra[856]: [0.001s][error][logging] Initialization of output 'file=/nix/store/cgwqpfna4mbf0bcwxg953v4v4qyipgw5-cassandra-4.1.8/bin/../logs/gc.log' using options 'filecount=10,filesize=10485760' failed.
cass0 # [    3.909206] cassandra[856]: Invalid -Xlog option '-Xlog:gc=info,heap*=trace,age*=debug,safepoint=info,promotion*=trace:file=/nix/store/cgwqpfna4mbf0bcwxg953v4v4qyipgw5-cassandra-4.1.8/bin/../logs/gc.log:time,uptime,pid,tid,level:filecount=10,filesize=10485760', see error log for details.
cass0 # [    3.909945] cassandra[856]: Error: Could not create the Java Virtual Machine.
cass0 # [    3.910217] cassandra[856]: Error: A fatal exception has occurred. Program will exit.
```
