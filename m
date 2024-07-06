From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 06 Jul 2024 09:34:48 +0000
Message-ID: <324831.c2211720328@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2211720328
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I seem to have the same issue:
```
       last 25 log lines:
       > Exts skipped    :     0
       > Exts tested     :    12
       > ---------------------------------------------------------------------
       >
       > Number of tests :    68                56
       > Tests skipped   :    12 ( 17.6%) --------
       > Tests warned    :     0 (  0.0%) (  0.0%)
       > Tests failed    :     1 (  1.5%) (  1.8%)
       > Tests passed    :    55 ( 80.9%) ( 98.2%)
       > ---------------------------------------------------------------------
       > Time taken      : 1.617 seconds
       > =====================================================================
       >
       > =====================================================================
       > FAILED TEST SUMMARY
       > ---------------------------------------------------------------------
       > APC: apcu_entry (exception) [tests/apc_entry_002.phpt]
       > =====================================================================
       >
       > You may have found a problem in PHP.
       > This report can be saved and used to open an issue on the bug tracker at
       > https://github.com/php/php-src/issues
       > This gives us a better understanding of PHP's behavior.
       > Do you want to save this report in a file? [Yn]: Report saved to: /build/source/php_test_results_20240706_0922.txt
```
I run it locally using:

```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 324831"       
```

On Ubuntu with Nix installed.
