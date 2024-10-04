From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: unreproducible `libpython3.13.so.1.0` and `libpython3.13.a`
Date: Fri, 04 Oct 2024 07:18:50 +0000
Message-ID: <346119.c2392997718@nixpkgs.nixlore.dev>
In-Reply-To: <346119@nixpkgs.nixlore.dev>
References: <346119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346119#issuecomment-2392997718
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing your input!

> The only reason for that ID to be modified, is if it's modified at the wrong time. So, the way the build system should work is that it generates that ID as the last step (and nothing should touch it afterwards). Clearly, that's not what is happening.

Why do we care if it's touched afterwards? As long as the end-result is deterministic that should be fine - though I agree the nicest way is to just generate it deterministically from the start and not touch it anymore after that.

> So, one way to debug this is to strace the complete build process and track exactly when the build ID is set (this is done via a flag to ld or the compiler). Then, you should get a complete history of.rhe build process and presumably some program is running after it which touches that file again, which strace can also tell you. Combine those steps and you can solve the problem, if one exists.

stracing all of the build indeed seems rather brute-force - I don't think that would be easy to achieve, and even if we could it would produce an unusable amount of output.

Looking at the 'regular' logs, it seems libpython3.13.so.1.0 is created with
```
gcc -shared -L/nix/store/qhf8n3srrg0vdd44k7q71fb0p5az15b5-bzip2-1.0.8/lib -L/nix/store/f0dmadrh535bpayz2r4q5lslg0m17lnw-expat-2.6.2/lib -L/nix/store/4ybgqxv43z9sk9lccwq6dgmz6j32syr1-libffi-3.4.6/lib -L/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/lib -L/nix/store/3hxxbbjc8r66nravvjind6ixhz7cpij1-mpdecimal-4.0.0/lib -L/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib -L/nix/store/1w90l4fm5lzhlybipfilyjij2das6w98-openssl-3.0.14/lib -L/nix/store/g2i5j8i0bwfih7hg2wbc15k2969bckn3-sqlite-3.46.0/lib -L/nix/store/4w3c2c11j2kmwxrznji2i7is53z5aldi-xz-5.6.2/lib -L/nix/store/rqs1zrcncqz3966khjndg1183cpdnqxs-zlib-1.3.1/lib -L/nix/store/897xqnq52vw76991r5m80h9j91370vj9-tzdata-2024a/lib -L/nix/store/8ad0k7rbn3rr9qiya29464g52asndxqi-gdbm-1.24-lib/lib -L/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib -L/nix/store/qhf8n3srrg0vdd44k7q71fb0p5az15b5-bzip2-1.0.8/lib -L/nix/store/f0dmadrh535bpayz2r4q5lslg0m17lnw-expat-2.6.2/lib -L/nix/store/4ybgqxv43z9sk9lccwq6dgmz6j32syr1-libffi-3.4.6/lib -L/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/lib -L/nix/store/3hxxbbjc8r66nravvjind6ixhz7cpij1-mpdecimal-4.0.0/lib -L/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib -L/nix/store/1w90l4fm5lzhlybipfilyjij2das6w98-openssl-3.0.14/lib -L/nix/store/g2i5j8i0bwfih7hg2wbc15k2969bckn3-sqlite-3.46.0/lib -L/nix/store/4w3c2c11j2kmwxrznji2i7is53z5aldi-xz-5.6.2/lib -L/nix/store/rqs1zrcncqz3966khjndg1183cpdnqxs-zlib-1.3.1/lib -L/nix/store/897xqnq52vw76991r5m80h9j91370vj9-tzdata-2024a/lib -L/nix/store/8ad0k7rbn3rr9qiya29464g52asndxqi-gdbm-1.24-lib/lib -L/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib -flto -fuse-linker-plugin -ffat-lto-objects -flto-partition=none -g  -Wl,-hlibpython3.13.so.1.0 -o libpython3.13.so.1.0 Modules/getbuildinfo.o Parser/token.o  Parser/pegen.o Parser/pegen_errors.o Parser/action_helpers.o Parser/parser.o Parser/string_parser.o Parser/peg_api.o Parser/lexer/buffer.o Parser/lexer/lexer.o Parser/lexer/state.o Parser/tokenizer/file_tokenizer.o Parser/tokenizer/readline_tokenizer.o Parser/tokenizer/string_tokenizer.o Parser/tokenizer/utf8_tokenizer.o Parser/tokenizer/helpers.o Parser/myreadline.o Objects/abstract.o Objects/boolobject.o Objects/bytes_methods.o Objects/bytearrayobject.o Objects/bytesobject.o Objects/call.o Objects/capsule.o Objects/cellobject.o Objects/classobject.o Objects/codeobject.o Objects/complexobject.o Objects/descrobject.o Objects/enumobject.o Objects/exceptions.o Objects/genericaliasobject.o Objects/genobject.o Objects/fileobject.o Objects/floatobject.o Objects/frameobject.o Objects/funcobject.o Objects/iterobject.o Objects/listobject.o Objects/longobject.o Objects/dictobject.o Objects/odictobject.o Objects/memoryobject.o Objects/methodobject.o Objects/moduleobject.o Objects/namespaceobject.o Objects/object.o Objects/obmalloc.o Objects/picklebufobject.o Objects/rangeobject.o Objects/setobject.o Objects/sliceobject.o Objects/structseq.o Objects/tupleobject.o Objects/typeobject.o Objects/typevarobject.o Objects/unicodeobject.o Objects/unicodectype.o Objects/unionobject.o Objects/weakrefobject.o Python/asm_trampoline.o Python/_warnings.o Python/Python-ast.o Python/Python-tokenize.o Python/asdl.o Python/assemble.o Python/ast.o Python/ast_opt.o Python/ast_unparse.o Python/bltinmodule.o Python/brc.o Python/ceval.o Python/codecs.o Python/compile.o Python/context.o Python/critical_section.o Python/crossinterp.o Python/dynamic_annotations.o Python/errors.o Python/flowgraph.o Python/frame.o Python/frozenmain.o Python/future.o Python/gc.o Python/gc_free_threading.o Python/gc_gil.o Python/getargs.o Python/getcompiler.o Python/getcopyright.o Python/getplatform.o Python/getversion.o Python/ceval_gil.o Python/hamt.o Python/hashtable.o Python/import.o Python/importdl.o Python/initconfig.o Python/interpconfig.o Python/instrumentation.o Python/instruction_sequence.o Python/intrinsics.o Python/jit.o Python/legacy_tracing.o Python/lock.o Python/marshal.o Python/modsupport.o Python/mysnprintf.o Python/mystrtoul.o Python/object_stack.o Python/optimizer.o Python/optimizer_analysis.o Python/optimizer_symbols.o Python/parking_lot.o Python/pathconfig.o Python/preconfig.o Python/pyarena.o Python/pyctype.o Python/pyfpe.o Python/pyhash.o Python/pylifecycle.o Python/pymath.o Python/pystate.o Python/pythonrun.o Python/pytime.o Python/qsbr.o Python/bootstrap_hash.o Python/specialize.o Python/structmember.o Python/symtable.o Python/sysmodule.o Python/thread.o Python/traceback.o Python/tracemalloc.o Python/getopt.o Python/pystrcmp.o Python/pystrtod.o Python/pystrhex.o Python/dtoa.o Python/formatter_unicode.o Python/fileutils.o Python/suggestions.o Python/perf_trampoline.o Python/perf_jit_trampoline.o Python/dynload_shlib.o     Modules/config.o Modules/main.o Modules/gcmodule.o Modules/atexitmodule.o  Modules/faulthandler.o  Modules/posixmodule.o  Modules/signalmodule.o  Modules/_tracemalloc.o  Modules/_suggestions.o  Modules/_codecsmodule.o  Modules/_collectionsmodule.o  Modules/errnomodule.o  Modules/_io/_iomodule.o Modules/_io/iobase.o Modules/_io/fileio.o Modules/_io/bytesio.o Modules/_io/bufferedio.o Modules/_io/textio.o Modules/_io/stringio.o  Modules/itertoolsmodule.o  Modules/_sre/sre.o  Modules/_sysconfig.o  Modules/_threadmodule.o  Modules/timemodule.o  Modules/_typingmodule.o  Modules/_weakref.o  Modules/_abc.o  Modules/_functoolsmodule.o  Modules/_localemodule.o  Modules/_operator.o  Modules/_stat.o  Modules/symtablemodule.o  Modules/pwdmodule.o Modules/getpath.o Python/frozen.o                          -ldl -L/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36/lib  -lm
```
... so the build id is not specified explicitly there. This line is no different between the hydra and local build logs, though - in fact there don't seem to be any real differences except for ordering and the parallelism (2 vs 16). Interestingly my local rebuild appears to create `/nix/store/a3njanrj2adfn0pz2hmh9i7vxkk36qfr-python3-3.13.0rc2/lib/python3.13` twice, but that seems harmless as well. I'll test with parallelism 2 just to be sure.

> it might just be an interaction of NixOS defaults

Possibly!

> assuming it is already reproducible on other operating systems (if those other systems have patches, first look at those).

That would indeed be interesting to investigate.

> I didn't see you using --pure flags, but perhaps those are implicit in flakes. I would not use flakes in bug reports, since they are still experimental.

I did not use flakes in my test, I just used `nix-build`. Both `nix-build` and `nix build` are pure by default, though - `--pure` is only a thing for `nix-shell`.

> If I had to wildly speculate, I would guess patchelf is executed after the build ID has been set, but if that were the case, perhaps patchelf should be modified to include an assertion or to log a warning when modifying the cryptographic hashes of other build systems, like this ID.

I think it's very likely patchelf is executed after the build ID has been set, but I don't see how that is relevant: while in practice the build id can be a hash (as a technique to hopefully generate the same one for each identical build), AFAIK for users it should be treated as just an ID, and should not be touched by patchelf.

> I would not recommend anyone to spend time on this until there is a script reproducing the issue.
>
> Right now, there's no proof there's a problem.

The issue is that the build is not independently bit-by-bit reproducible. You can reproduce it with `nix-build '<nixpkgs>' -A python313 --check --keep-failed`. I don't understand what more you're looking for?
