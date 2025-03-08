From: "nta" <nta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shadps4: Emulator crashes when trying to boot Bloodborne
Date: Sat, 08 Mar 2025 15:12:33 +0000
Message-ID: <376814.c2708347192@nixpkgs.nixlore.dev>
In-Reply-To: <376814@nixpkgs.nixlore.dev>
References: <376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376814#issuecomment-2708347192
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying stack trace here points to a crash inside SDL:
```
(lldb) bt
* thread #86, name = '.shadps4-wrappe', stop reason = signal SIGSEGV: address not mapped to object (fault address: 0x0)
  * frame #0: 0x0000000000000000
    frame #1: 0x000055555641ab48 .shadps4-wrapped`X11_InitPen + 200
    frame #2: 0x0000555556348989 .shadps4-wrapped`X11_VideoInit + 1785
    frame #3: 0x00005555563281ee .shadps4-wrapped`SDL_VideoInit + 606
    frame #4: 0x0000555556393fc8 .shadps4-wrapped`SDL_InitSubSystem_REAL + 136
    frame #5: 0x0000555555c2efb6 .shadps4-wrapped`Frontend::WindowSDL::WindowSDL(int, int, Input::GameController*, std::basic_string_view<char, std::char_traits<char>>) + 134
    frame #6: 0x0000555555c26e67 .shadps4-wrapped`Core::Emulator::Run(std::filesystem::__cxx11::path const&, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>>>) + 2007
    frame #7: 0x0000555555b63089 .shadps4-wrapped`std::thread::_State_impl<std::thread::_Invoker<std::tuple<MainWindow::StartEmulator(std::filesystem::__cxx11::path)::'lambda'()>>>::_M_run() + 73
    frame #8: 0x00007ffff0ced0a4 libstdc++.so.6`execute_native_thread_routine + 20
    frame #9: 0x00007ffff08972e3 libc.so.6`start_thread + 899
    frame #10: 0x00007ffff091b2fc libc.so.6`__clone3 + 44
```
This maps to a call to XIQueryDevice in the SDL3 fork from shadps4:

https://github.com/shadps4-emu/ext-SDL/blob/a336b62d8b0b97b09214e053203e442e2b6e2be5/src/video/x11/SDL_x11pen.c#L317

... which technically would be an upstream SDL bug, since calls should check if [dynamic symbol resolution](https://github.com/libsdl-org/SDL/blob/0306b5a865b7e7e8ff52f107c00c002cdddaae02/src/video/x11/SDL_x11sym.h#L301) found libXi symbols:

https://github.com/libsdl-org/SDL/blob/0306b5a865b7e7e8ff52f107c00c002cdddaae02/src/video/x11/SDL_x11xinput2.c#L146

Adding `sdl3` to buildInputs [should](https://github.com/shadps4-emu/shadPS4/blob/6b3746f3a688cd4c7c2acfbbe8238ebd97235d37/externals/CMakeLists.txt#L77) serve to make shadps4 build with system SDL, which will inherit the [dlopenBuildInputs path](https://github.com/NixOS/nixpkgs/blob/e9b255a8c4b9df882fdbcddb45ec59866a4a8e7c/pkgs/by-name/sd/sdl3/package.nix#L176) from the SDL3 derivation, and does appear to fix this issue. I'll probably make a pull request for this (and maybe an update to 0.6.0) shortly.
