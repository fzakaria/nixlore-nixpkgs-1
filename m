From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.tclcsv: init at 2.4.3
Date: Tue, 19 May 2026 04:53:07 +0000
Message-ID: <367887.r4315823336@nixpkgs.nixlore.dev>
In-Reply-To: <367887@nixpkgs.nixlore.dev>
References: <367887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367887#pullrequestreview-4315823336
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It is working fine
```tcl
TCLLIBPATH="$PWD/result/lib/tclcsv2.4.3" nix shell .#tcl --command tclsh <<'EOF'
package require tclcsv
set f [open test.csv w]
tclcsv::csv_write $f {{a b c}}
close $f
set f [open test.csv r]
puts [tclcsv::csv_read $f]
close $f
file delete test.csv
EOF
{a b c}
```
----

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package tclPackages.tclcsv`
Commit: `757e22cb180e659cafb7e7bc532e42294c84dd5d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tclPackages.tclcsv

Reviewed-by: iamanaws <iamanaws@users.noreply.github.com>
