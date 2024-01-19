From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.15p4 -> 1.9.15p5
Date: Fri, 19 Jan 2024 11:09:24 +0000
Message-ID: <277844.c1900208671@nixpkgs.nixlore.dev>
In-Reply-To: <277844@nixpkgs.nixlore.dev>
References: <277844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277844#issuecomment-1900208671
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build:

- mysql-workbench
<pre>
[5/788] Building CXX object tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o
FAILED: tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o
/nix/store/xq8920m5mbd83vdlydwli7qsh67gfm5v-gcc-wrapper-13.2.0/bin/g++ -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGTK_DISABLE_SINGLE_INCLUDES -DRAPIDJSON_HAS_STDSTRING -D__STDC_FORMAT_MACROS -I/build/>
In file included from /build/mysql-workbench-community-8.0.34-src/tools/genobj/genobj.cpp:32:
/build/mysql-workbench-community-8.0.34-src/library/grt/src/grt.h:2115:59: error: 'xmlNodePtr' has not been declared
 2115 |     static MetaClass *from_xml(const std::string &source, xmlNodePtr node);
      |                                                           ^~~~~~~~~~
/build/mysql-workbench-community-8.0.34-src/library/grt/src/grt.h:2153:19: error: 'xmlNodePtr' has not been declared
 2153 |     void load_xml(xmlNodePtr node);
      |                   ^~~~~~~~~~
/build/mysql-workbench-community-8.0.34-src/library/grt/src/grt.h:2154:30: error: 'xmlNodePtr' has not been declared
 2154 |     void load_attribute_list(xmlNodePtr node, const std::string &member = "");
      |                              ^~~~~~~~~~
/build/mysql-workbench-community-8.0.34-src/library/grt/src/grt.h:2534:5: error: 'xmlDocPtr' does not name a type
 2534 |     xmlDocPtr load_xml(const std::string &path);
      |     ^~~~~~~~~
/build/mysql-workbench-community-8.0.34-src/library/grt/src/grt.h:2535:27: error: 'xmlDocPtr' has not been declared
 2535 |     void get_xml_metainfo(xmlDocPtr doc, std::string &doctype_ret, std::string &version_ret);
      |                           ^~~~~~~~~
/build/mysql-workbench-community-8.0.34-src/library/grt/src/grt.h:2536:30: error: 'xmlDocPtr' has not been declared
 2536 |     ValueRef unserialize_xml(xmlDocPtr doc, const std::string &source_path);
      |                              ^~~~~~~~~
[6/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CallTip.cxx.o
[7/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/AutoComplete.cxx.o
[8/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CaseConvert.cxx.o
ninja: build stopped: subcommand failed.
</pre>

  14 packages built:

- charliecloud
- check_zfs
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- lxqt.lxqt-sudo
- pmbootstrap
- pmbootstrap.dist
- qsudo
- sudo
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

Running `nix-build -A mysql-workbench` on commit 66bce6f2a026 passes, not sure why is it different for nixpkgs-review.
