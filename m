From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sat, 26 Apr 2025 15:48:37 +0000
Message-ID: <400458.c2832338406@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2832338406
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval of packages under nextcloud30Packages.apps with:

```
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/7lrywm0zarcd43mbdw93j03yl2n57ik6-source/pkgs/servers/nextcloud/packages/default.nix:52:11:
           51|           pname: data:
           52|           self.mkNextcloudDerivation {
             |           ^
           53|             inherit pname data;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/7lrywm0zarcd43mbdw93j03yl2n57ik6-source/pkgs/servers/nextcloud/packages/default.nix:31:9:
           30|         { pname, data }:
           31|         pkgs.fetchNextcloudApp {
             |         ^
           32|           appName = pname;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'teams'
       at /nix/store/7lrywm0zarcd43mbdw93j03yl2n57ik6-source/pkgs/build-support/fetchnextcloudapp/default.nix:8:1:
            7| }:
            8| {
             | ^
            9|   url,

```

and also of varnish60Packages.{digest,dynamic,modules}: 

```
error:
       … in the condition of the assert statement
         at /nix/store/pskdfhj9vaw5q9ixfw3mcaqivx212n11-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       … while evaluating 'validity' to select 'handled' on it
         at /nix/store/pskdfhj9vaw5q9ixfw3mcaqivx212n11-source/pkgs/stdenv/generic/make-derivation.nix:733:22:
          732|
          733|     extendDerivation validity.handled (
             |                      ^
          734|       {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'maintainers' missing
       at /nix/store/pskdfhj9vaw5q9ixfw3mcaqivx212n11-source/pkgs/servers/varnish/digest.nix:50:46:
           49|     homepage = "https://github.com/varnish/libvmod-digest";
           50|     inherit (varnish.meta) license platforms maintainers;
             |                                              ^
           51|   };

```
