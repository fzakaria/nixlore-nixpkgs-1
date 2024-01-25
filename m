From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.36 -> 0.37
Date: Thu, 25 Jan 2024 16:37:56 +0000
Message-ID: <281384.c1910575037@nixpkgs.nixlore.dev>
In-Reply-To: <281384@nixpkgs.nixlore.dev>
References: <281384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281384#issuecomment-1910575037
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should mark the package as broken

I probably should have done this but I didn't remember to do it. @nbdd0121 can you please create a PR for that?

> Is there a way to unbreak the package?

Looking at the error message
```
/build/source/frontends/systemverilog/uhdm_common_frontend.cc: In member function 'virtual void systemverilog_plugin::UhdmCommonFrontend::execute(std::istream*&, std::string, std::vector<std::__cxx11::basic_string<char> >, Yosys::RTLIL::Design*)':
/build/source/frontends/systemverilog/uhdm_common_frontend.cc:154:21: error: too few arguments to function 'void Yosys::AST::process(Yosys::RTLIL::Design*, AstNode*, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool, bool)'
  154 |         AST::process(design, current_ast, dump_ast1, dump_ast2, no_dump_ptr, dump_vlog1, dump_vlog2, dump_rtlil, false, false, false, false, false,
      |         ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  155 |                      false, false, false, false, false, dont_redefine, false, defer, default_nettype_wire);
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/frontends/systemverilog/uhdm_common_frontend.h:20,
                 from /build/source/frontends/systemverilog/uhdm_common_frontend.cc:20:
/nix/store/7cpr7yd7hb2vvmbh3zlji4kqy5whnr6p-yosys-0.37/share/yosys/include/frontends/ast/ast.h:379:14: note: declared here
  379 |         void process(RTLIL::Design *design, AstNode *ast, bool nodisplay, bool dump_ast1, bool dump_ast2, bool no_dump_ptr, bool dump_vlog1, bool dump_vlog2, bool dump_rtlil, bool nolatches, bool nomeminit,
      |              ^~~~~~~
make: *** [Makefile:449: /build/source/build/release/systemverilog-plugin/uhdm_common_frontend.o] Error 1
```
It looks to me like there was a change to the API of Yosys and synlig probably needs to be updated.

@hzeller if you also think this is an upstream bug, can you please create a bug report?
