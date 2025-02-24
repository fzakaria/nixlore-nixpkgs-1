From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: fails to launch on x86 linux
Date: Mon, 24 Feb 2025 22:39:39 +0000
Message-ID: <384743.c2679829009@nixpkgs.nixlore.dev>
In-Reply-To: <384743@nixpkgs.nixlore.dev>
References: <384743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384743#issuecomment-2679829009
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same on aarch64-linux (except running electron_33 on its own does not segfault)
```

Thread 1 "electron" received signal SIGSEGV, Segmentation fault.
0x0000aaaab52c87ac in napi_module_register_by_symbol(v8::Local<v8::Object>, v8::Local<v8::Value>, v8::Local<v8::Context>, napi_value__* (*)(napi_env__*, napi_value__*), int) ()
(gdb) bt
#0  0x0000aaaab52c87ac in napi_module_register_by_symbol(v8::Local<v8::Object>, v8::Local<v8::Value>, v8::Local<v8::Context>, napi_value__* (*)(napi_env__*, napi_value__*), int) ()
#1  0x0000aaaab52da8d4 [PAC] in std::__Cr::__function::__func<node::binding::DLOpen(v8::FunctionCallbackInfo<v8::Value> const&)::$_0, std::__Cr::allocator<node::binding::DLOpen(v8::FunctionCallbackInfo<v8::Value> const&)::$_0>, bool (node::binding::DLib*)>::operator()(node::binding::DLib*&&) [clone .7c615a08d3fa147d897e7ccdbe9ce979] ()
#2  0x0000aaaab52aae74 [PAC] in node::Environment::TryLoadAddon(char const*, int, std::__Cr::function<bool (node::binding::DLib*)> const&) ()
#3  0x0000aaaab52d8ca8 [PAC] in node::binding::DLOpen(v8::FunctionCallbackInfo<v8::Value> const&) ()
#4  0x0000aaaaf7e1013c [PAC] in ?? ()
#5  0x0000004400320000 in ?? ()
Backtrace stopped: previous frame inner to this frame (corrupt stack?)
(gdb) 
```
removing keytar / useKeytar = false resolves it
