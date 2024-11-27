From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Internal compiler error (Segmentation fault) in GCC when building z3, qtwebengine
Date: Wed, 27 Nov 2024 14:16:41 +0000
Message-ID: <355935.c2503993534@nixpkgs.nixlore.dev>
In-Reply-To: <355935@nixpkgs.nixlore.dev>
References: <355935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355935#issuecomment-2503993534
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another, when building `python311Packages.openusd`. The bad (but also good) aspect of these is that they often disappear when re-running the same build. I might have to look into reporting this upstream.
```
/nix/store/kd1amvbva27hbqajakffvrhjcblz1npn-gcc-14-20241116/include/c++/14-20241116/bits/stl_vector.h:370:7: internal compiler error: Segmentation fault
  370 |       }
      |       ^
0x20db3f4 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x20dbc29 internal_error(char const*, ...)
        ???:0
0xf7580f crash_signal(int)
        ???:0
0x7df42b cp_gimplify_expr(tree_node**, gimple**, gimple**)
        ???:0
0xc67194 gimplify_expr(tree_node**, gimple**, gimple**, bool (*)(tree_node*), int)
        ???:0
0xc67be8 gimplify_expr(tree_node**, gimple**, gimple**, bool (*)(tree_node*), int)
        ???:0
0xc7698e gimplify_bind_expr(tree_node**, gimple**)
        ???:0
0xc68306 gimplify_expr(tree_node**, gimple**, gimple**, bool (*)(tree_node*), int)
        ???:0
0xc6b91c gimplify_and_add(tree_node*, gimple**)
        ???:0
0x7df16c cp_gimplify_expr(tree_node**, gimple**, gimple**)
        ???:0
0xc67194 gimplify_expr(tree_node**, gimple**, gimple**, bool (*)(tree_node*), int)
        ???:0
0xc6bace gimplify_body(tree_node*, bool)
        ???:0
0xc6beba gimplify_function_tree(tree_node*)
        ???:0
0xac5737 cgraph_node::analyze()
        ???:0
0xac7eb7 analyze_functions(bool)
        ???:0
0xac8b7d symbol_table::finalize_compilation_unit()
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
