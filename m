From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xboxdrv
Date: Wed, 25 Dec 2024 17:11:47 +0000
Message-ID: <368119.c2561955157@nixpkgs.nixlore.dev>
In-Reply-To: <368119@nixpkgs.nixlore.dev>
References: <368119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368119#issuecomment-2561955157
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get, can't rebuild anymore:
```
error: builder for '/nix/store/16aas80ng2a79g3fc9fnw7wfmdjd35js-xboxdrv-0.8.8.drv' failed with exit code 2;
       last 25 log lines:
       >   837 |         process_name_value_string(opt.argument, boost::bind(&CommandLineParser::set_relative_axis, this, _1, _2));
       >       |                                                 ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/helper.hpp:33:126: note: in passing argument 2 of ‘void process_name_value_string(const std::string&, const boost::function<void(const std::__cxx11::basic_string<char>&, const std::__cxx11::basic_string<char>&)>&)’
       >    33 | void process_name_value_string(const std::string& str, const boost::function<void (const std::string&, const std::string&)>& func);
       >       |                                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
       > src/command_line_options.cpp:841:60: error: invalid initialization of reference of type ‘const boost::function<void(const std::__cxx11::basic_string<char>&, const std::__cxx11::basic_string<char>&)>&’ from expression of type ‘boost::_bi::bind_t<boost::_bi::unspecified, void (CommandLineParser::*)(const std::__cxx11::basic_string<char>&, const std::__cxx11::basic_string<char>&), boost::_bi::list<boost::_bi::value<CommandLineParser*>, boost::arg<1>, boost::arg<2> > >’
       >   841 |         process_name_value_string(opt.argument, boost::bind(&CommandLineParser::set_axis_sensitivity, this, _1, _2));
       >       |                                                 ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/helper.hpp:33:126: note: in passing argument 2 of ‘void process_name_value_string(const std::string&, const boost::function<void(const std::__cxx11::basic_string<char>&, const std::__cxx11::basic_string<char>&)>&)’
       >    33 | void process_name_value_string(const std::string& str, const boost::function<void (const std::string&, const std::string&)>& func);
       >       |                                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
       > include/boost/lexical_cast/try_lexical_convert.hpp: In instantiation of ‘bool boost::conversion::detail::try_lexical_convert(const Source&, Target&) [with Target = int; Source = std::__cxx11::basic_string<char>]’:
       > include/boost/lexical_cast.hpp:42:60:   required from ‘Target boost::lexical_cast(const Source&) [with Target = int; Source = std::__cxx11::basic_string<char>]’
       > src/command_line_options.cpp:574:48:   required from here
       >   574 |         opts.timeout = boost::lexical_cast<int>(opt.argument);
       >       |                        ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
       > include/boost/lexical_cast/try_lexical_convert.hpp:52:26: error: ‘static_assert’ was not declared in this scope
       > include/boost/lexical_cast/try_lexical_convert.hpp: In instantiation of ‘bool boost::conversion::detail::try_lexical_convert(const Source&, Target&) [with Target = float; Source = std::__cxx11::basic_string<char>]’:
       > include/boost/lexical_cast.hpp:42:60:   required from ‘Target boost::lexical_cast(const Source&) [with Target = float; Source = std::__cxx11::basic_string<char>]’
       > src/command_line_options.cpp:1257:73:   required from here
       >  1257 |     = AxisFilterPtr(new SensitivityAxisFilter(boost::lexical_cast<float>(value)));
       >       |                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
       > include/boost/lexical_cast/try_lexical_convert.hpp:52:26: error: ‘static_assert’ was not declared in this scope
       > scons: *** [src/command_line_options.o] Error 1
       > scons: building terminated because of errors.
       For full logs, run 'nix log /nix/store/16aas80ng2a79g3fc9fnw7wfmdjd35js-xboxdrv-0.8.8.drv'.
```
