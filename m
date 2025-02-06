From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.11.1 -> 0.11.4
Date: Thu, 06 Feb 2025 00:53:40 +0000
Message-ID: <379682.c2638363285@nixpkgs.nixlore.dev>
In-Reply-To: <379682@nixpkgs.nixlore.dev>
References: <379682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379682#issuecomment-2638363285
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the chance?
```
libemilua.so.0.11.0.p/state.cpp: In function 'int emilua::on_external_package(std::shared_lock<std::shared_mutex>&, std::shared_ptr<vm_context>, ContextType, std::string_view, lua_State*)':
libemilua.so.0.11.0.p/state.cpp:1006:34: warning: 'module_is_leaf' may be used uninitialized [-Wmaybe-uninitialized]
 1006 |         return start_module_fiber(
      |                ~~~~~~~~~~~~~~~~~~^
 1007 |             L, vm_ctx, lua_context,
      |             ~~~~~~~~~~~~~~~~~~~~~~~
 1008 |             module_path,
      |             ~~~~~~~~~~~~          
 1009 |             module_source,
      |             ~~~~~~~~~~~~~~        
 1010 |             module_is_leaf,
      |             ~~~~~~~~~~~~~~~       
 1011 |             /*import_root=*/p,
      |             ~~~~~~~~~~~~~~~~~~    
 1012 | #if __has_include(<experimental/memory>) && !BOOST_LIB_STD_CXX
      | ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1013 |             std::experimental::make_observer(&commit_package_as_loaded)
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1014 | #else
      | ~~~~~                             
 1015 |             &commit_package_as_loaded
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~
 1016 | #endif // __has_include(<experimental/memory>) && !BOOST_LIB_STD_CXX
      | ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1017 |         );
      |         ~                         
libemilua.so.0.11.0.p/state.cpp:856:14: note: 'module_is_leaf' was declared here
  856 |         bool module_is_leaf;
      |              ^~~~~~~~~~~~~~
```
