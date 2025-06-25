From: "c0d3h01" <c0d3h01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql-workbench
Date: Wed, 25 Jun 2025 07:44:07 +0000
Message-ID: <418803.c3003727252@nixpkgs.nixlore.dev>
In-Reply-To: <418803@nixpkgs.nixlore.dev>
References: <418803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418803#issuecomment-3003727252
X-GitHub-Login: c0d3h01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt  Hey there is same issue, while building workbench

- system = `NixOS 25.11 (Xantusia) x86_64`
- nixpkgs = `unstable`
- kernel = `Linux 6.12.34`
```
error: builder for '/nix/store/hb19c2ndkc80qd1bbnhq4fcz1sh8pv72-mysql-workbench-8.0.42.drv' failed with exit code 1;
       last 25 log lines:
       > cc1plus: all warnings being treated as errors
       > [242/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/form_view_base.cpp.o
       > In file included from /build/mysql-workbench-community-8.0.42-src/frontend/linux/linux_utilities/plugin_editor_base.h:34,
       >                  from /build/mysql-workbench-community-8.0.42-src/frontend/linux/linux_utilities/form_view_base.cpp:26:
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1388:40: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
       >  1388 |     explicit ListRef<internal::Integer>(const ValueRef &lvalue) : BaseListRef(lvalue) {
       >       |                                        ^
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1388:40: note: remove the '< >'
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1816:37: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
       >  1816 |     explicit ListRef<internal::Dict>(const ValueRef &lvalue) : BaseListRef(lvalue) {
       >       |                                     ^
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1816:37: note: remove the '< >'
       > [243/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/listmodel_wrapper.cpp.o
       > In file included from /build/mysql-workbench-community-8.0.42-src/backend/wbpublic/grt/tree_model.h:33,
       >                  from /build/mysql-workbench-community-8.0.42-src/frontend/linux/linux_utilities/listmodel_wrapper.h:46,
       >                  from /build/mysql-workbench-community-8.0.42-src/frontend/linux/linux_utilities/listmodel_wrapper.cpp:25:
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1388:40: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
       >  1388 |     explicit ListRef<internal::Integer>(const ValueRef &lvalue) : BaseListRef(lvalue) {
       >       |                                        ^
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1388:40: note: remove the '< >'
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1816:37: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
       >  1816 |     explicit ListRef<internal::Dict>(const ValueRef &lvalue) : BaseListRef(lvalue) {
       >       |                                     ^
       > /build/mysql-workbench-community-8.0.42-src/library/grt/src/grt.h:1816:37: note: remove the '< >'
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/hb19c2ndkc80qd1bbnhq4fcz1sh8pv72-mysql-workbench-8.0.42.drv
```
Here nix log

![Image](https://github.com/user-attachments/assets/7d3a98fd-f368-4114-8733-368c933c5ddc)
