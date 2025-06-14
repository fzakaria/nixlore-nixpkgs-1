From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.0.3 -> 8.1.2
Date: Sat, 14 Jun 2025 18:24:01 +0000
Message-ID: <401336.c2972966883@nixpkgs.nixlore.dev>
In-Reply-To: <401336@nixpkgs.nixlore.dev>
References: <401336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401336#issuecomment-2972966883
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me these tests always fail (x86_64-linux):
```
[err]: Active Defrag main dictionary: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[err]: Active Defrag eval scripts: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[err]: Active Defrag big hash: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[err]: Active Defrag big list: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[err]: Active Defrag big set: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[err]: Active Defrag big zset: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[err]: Active Defrag stream: standalone in tests/unit/memefficiency.tcl
Expected '1.00' to be more than '1.4' (context: type proc line 17 cmd {assert_morethan $frag $value} proc ::validate_frag_ratio level 2)
[exception]: Executing test client: ERR CONFIG SET failed (possibly related to argument 'activedefrag') - Active defragmentation cannot be enabled: it requires a server compiled with a modified Jemalloc like the one shipped by default with the source distribution.
ERR CONFIG SET failed (possibly related to argument 'activedefrag') - Active defragmentation cannot be enabled: it requires a server compiled with a modified Jemalloc like the one shipped by default with the source distribution
```
