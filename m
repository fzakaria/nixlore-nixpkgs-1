From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] New category for sourceProvenance: machineGenerated
Date: Wed, 21 Aug 2024 01:42:46 +0000
Message-ID: <335487.c2300092015@nixpkgs.nixlore.dev>
In-Reply-To: <335487@nixpkgs.nixlore.dev>
References: <335487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335487#issuecomment-2300092015
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `readable`/`unreadable` is a good distinction. What i hoped to illustrate is that what we consider bytecode and not is kinda arbitrary.

consider cpython bytecode:

```python
>>> def hello(a, b): return a + b
>>> hello.__code__.co_code
b'\x97\x00|\x00|\x01z\x00\x00\x00S\x00'
>>> import dis
>>> dis.dis(hello)
  1           0 RESUME                   0
              2 LOAD_FAST                0 (a)
              4 LOAD_FAST                1 (b)
              6 BINARY_OP                0 (+)
             10 RETURN_VALUE
```

In its binary form we consider it bytecode, but in its disassembled form one might very well consider it machine generated assembly. This bytecode is designed to run in the python runtime. Minified js, or maybe even jsfuck, is designed to run in the javascript runtime. Whether the parser is recursive or just a simple switch-case lookup is really just an implementation detail of the runtime. `binaryBytecode` is machine generated code that requires a runtime or vm to run, as opposed to `binaryNativeCode` which is inherently platform dependent.
