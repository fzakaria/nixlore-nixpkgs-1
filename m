From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmsynth
Date: Fri, 24 Jan 2025 19:36:32 +0000
Message-ID: <373829.c2613249462@nixpkgs.nixlore.dev>
In-Reply-To: <373829@nixpkgs.nixlore.dev>
References: <373829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373829#issuecomment-2613249462
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to pick the older `lvtk` doesn’t seem to go smooth either. Picking derivation from 4cc798563650bed53f6e1bca4521bd9beb314246:
```
copying waf to ./waf...
waf configure flags: --prefix=/nix/store/igfizdr0knzfnrmzljj4amxaspxijb99-lvtk-1.2.0 --boost-includes=/nix/store/cqnj4iwzabn5crvvcigx5cjd2jif7n5y-boost-1.81.0-dev/include --boost-libs=/nix/store/jn0mgmpirinjs8ag3iznn8j8jl2dp93s-boost-1.81.0/lib configure
/build/source/tools/waf/autowaf.py:378: SyntaxWarning: invalid escape sequence '\/'
  ['<script.*><\/script>', ''],
/build/source/tools/waf/autowaf.py:379: SyntaxWarning: invalid escape sequence '\/'
  ['<hr\/><a name="details" id="details"><\/a><h2>.*<\/h2>', ''],
/build/source/tools/waf/autowaf.py:380: SyntaxWarning: invalid escape sequence '\/'
  ['<link href=\"tabs.css\" rel=\"stylesheet\" type=\"text\/css\"\/>',
/build/source/tools/waf/autowaf.py:382: SyntaxWarning: invalid escape sequence '\/'
  ['<img class=\"footer\" src=\"doxygen.png\" alt=\"doxygen\"\/>',
Invalid "type=str" in add_option (must be a class, not a string)
Invalid "type=str" in add_option (must be a class, not a string)
Invalid "type=str" in add_option (must be a class, not a string)
Invalid "type=str" in add_option (must be a class, not a string)
Invalid "type=str" in add_option (must be a class, not a string)
Invalid "type=str" in add_option (must be a class, not a string)
Traceback (most recent call last):
  File "/build/source/.waf3-2.1.4-f26ae9cb6a39df1f8098934f1c801f21/waflib/Scripting.py", line 122, in waf_entry_point
    run_commands()
  File "/build/source/.waf3-2.1.4-f26ae9cb6a39df1f8098934f1c801f21/waflib/Scripting.py", line 181, in run_commands
    parse_options()
  File "/build/source/.waf3-2.1.4-f26ae9cb6a39df1f8098934f1c801f21/waflib/Scripting.py", line 161, in parse_options
    ctx.execute()
  File "/build/source/.waf3-2.1.4-f26ae9cb6a39df1f8098934f1c801f21/waflib/Options.py", line 206, in execute
    super(OptionsContext,self).execute()
  File "/build/source/.waf3-2.1.4-f26ae9cb6a39df1f8098934f1c801f21/waflib/Context.py", line 92, in execute
    self.recurse([os.path.dirname(g_module.root_path)])
  File "/build/source/.waf3-2.1.4-f26ae9cb6a39df1f8098934f1c801f21/waflib/Context.py", line 133, in recurse
    user_function(self)
  File "/build/source/wscript", line 42, in options
    autowaf.set_options(opts)
  File "/build/source/tools/waf/autowaf.py", line 47, in set_options
    dirs_options.add_option(option)
  File "/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/lib/python3.12/argparse.py", line 1461, in add_argument
    if not args or len(args) == 1 and args[0][0] not in chars:
                                      ~~~~~~~^^^
TypeError: '_StoreAction' object is not subscriptable
```
I assume the older `lvtk` is not compatible with newer `wafHook` from nixpkgs?
