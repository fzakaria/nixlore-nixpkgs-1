From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Tue, 12 Nov 2024 16:29:34 +0000
Message-ID: <327052.r2430112333@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#pullrequestreview-2430112333
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails due to compiler bug :upside_down_face:
```
during RTL pass: cse1
../src/ast/simplifiers/eliminate_predicates.cpp: In lambda function:
../src/ast/simplifiers/eliminate_predicates.cpp:543:5: internal compiler error: Segmentation fault
  543 |     };
      |     ^
src/tactic/bv/bv_bounds_tactic.cpp
0x1d35627 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x1d36547 internal_error(char const*, ...)
        ???:0
0xe588df crash_signal(int)
        ???:0
0x1b21ed2 fast_dce(bool)
        ???:0
0x1b22994 run_fast_df_dce()
        ???:0
0xa41210 df_lr_finalize(bitmap_head*)
        ???:0
0xa3a64d df_analyze_problem(dataflow*, bitmap_head*, int*, int)
        ???:0
0xa3a729 df_analyze_1()
        ???:0
0x1b1ef1c cse_main(rtx_insn*, int) [clone .isra.0]
        ???:0
0x1b201f6 (anonymous namespace)::pass_cse::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
