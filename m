From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 17 Jun 2024 11:24:58 +0000
Message-ID: <318210.c2173131202@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2173131202
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW today I experienced `mscore` crashing for me, and I checked the backtrace (`coredumpctl debug -1`) and this is what I found:
```
#0  0x00007f94f2b09af1 in ms_InstrumentList_get_next () from /home/doron/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
[Current thread is 1 (Thread 0x7f9562963900 (LWP 1558929))]
(gdb) bt
#0  0x00007f94f2b09af1 in ms_InstrumentList_get_next () from /home/doron/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
#1  0x0000000001cebe1c in mu::musesampler::MuseSamplerResolver::instruments() const ()
#2  0x000000000151ee27 in mu::notation::InstrumentsRepository::loadMuseInstruments(std::unordered_map<mu::String, mu::engraving::InstrumentTemplate const*, std::hash<mu::String>, std::equal_to<mu::String>, std::allocator<std::pair<mu::String const, mu::engraving::InstrumentTemplate const*> > > const&) ()
#3  0x00000000015222ab in mu::notation::InstrumentsRepository::load() ()
#4  0x0000000001383155 in mu::notation::NotationModule::onInit(mu::framework::IApplication::RunMode const&) ()
#5  0x0000000000bdd20f in mu::app::App::run(int, char**) ()
#6  0x00000000007a453c in main ()
```
Interestingly:
```
$ ldd ~/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
	linux-vdso.so.1 (0x00007ffdb4fe2000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007fe71091d000)
	libgcc_s.so.1 => /nix/store/1q9vc0lq7qjlfjz47mfmlzdf86c543jy-xgcc-13.2.0-libgcc/lib/libgcc_s.so.1 (0x00007fe71107b000)
	libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007fe710730000)
	/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007fe7110a2000)
```
So indeed this issue is related to external shared objects that are not compatible with NixOS. I'm still a bit confused as to why in your case it doesn't necessarily crash, and instead it silently fails and you don't see the muse sounds...

It'd be interesting to try to `patchelf` that `~/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so` file before you run `mscore`... In anycase, this should also be discussed with @thilobillerbeck .
