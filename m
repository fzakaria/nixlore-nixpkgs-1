From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elixir-ls: fix elixir stdlib code detection, elixir: fix deterministic builds and 1.17 max OTP
Date: Tue, 22 Jul 2025 19:05:01 +0000
Message-ID: <423588.c3104439444@nixpkgs.nixlore.dev>
In-Reply-To: <423588@nixpkgs.nixlore.dev>
References: <423588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423588#issuecomment-3104439444
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the patch is being applied (I copied the `./apps` folder to `$out` through `postInstall` in an `overrideAttrs` and inspected it), yet:

```
{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"** (FunctionClauseError) no function clause matching in IO.chardata_to_string/1    \n    \n    The following arguments were given to IO.chardata_to_string/1:\n    \n        # 1\n        nil\n    \n    Attempted function clauses (showing 2 out of 2):\n    \n        def chardata_to_string(+string+) when -is_binary(string)-\n        def chardata_to_string(+list+) when -is_list(list)-\n    \n    (elixir 1.14.5) lib/io.ex:670: IO.chardata_to_string/1\n    (elixir 1.14.5) lib/file.ex:219: File.exists?/2\n    (language_server 0.28.1) lib/language_server.ex:146: ElixirLS.LanguageServer.check_elixir_sources/0\n    (language_server 0.28.1) lib/language_server.ex:63: ElixirLS.LanguageServer.main/0\n    (elixir 1.14.5) lib/code.ex:1260: Code.require_file/2","type":2}}
```

Is someone else observing the same? (Nixpkgs `2baf8e1658cba84a032c3a8befb1e7b06629242a`)
