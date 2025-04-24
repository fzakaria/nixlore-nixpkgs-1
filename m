From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `libconfuse` support to `pkgs.formats`
Date: Thu, 24 Apr 2025 21:34:45 +0000
Message-ID: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libconfuse `is a C library for reading config files. It defines its own config DSL, which is lightly documented [in this tutorial](https://www.nongnu.org/confuse/tutorial-html/index.html), but to see the complete set of features, you need to read [cfgtest.c](https://github.com/libconfuse/libconfuse/blob/v3.3/examples/cfgtest.c), which shows off everything it can do.

[I asked about this in discourse](https://discourse.nixos.org/t/is-there-a-way-to-use-pkgs-formats-with-libconfuse/62836/3). @aanderse pointed me to watchdogd, which has support for a simple subset of libconfig [(bool, int, float, str)](https://github.com/NixOS/nixpkgs/blob/26d499fc9f1d567283d5d56fcf367edd815dba1d/nixos/modules/services/monitoring/watchdogd.nix#L55-L58).

Missing features include:

- lists: https://www.nongnu.org/confuse/tutorial-html/ar01s03.html
  ```
  delays = {145.12345, .6,42, 4.987e2}
  ```
- [sections](https://github.com/libconfuse/libconfuse/blob/v3.3/examples/test.conf#L42-L49) (and [nested sections](https://github.com/libconfuse/libconfuse/blob/v3.3/examples/test.conf#L46-L48))
  - Note that sections must have a "name", but need not have a "title". For example:
    ```
    bookmark ftp.du.se {
      // I am a section! My name is "bookmark", my title is "ftp.du.se"
    }

    bookmark {
      // I am a section! My name is "bookmark" and I have no title.
    }
    ```
- Function calls:
  ```
  /* functions can be called with variable number of arguments
   */
  func( "one", "two", 'three',four )
  func( 1, 2 )
  ```
- Multiline strings, strings with quotes, etc. I'm pretty sure this is somewhat broken in watchdogd right now:
  ```
  multiline-value = "line1
  line2"

  value-with-quote = "this is a double quote: \", isn't it nice?"
  ```

- TBD (see this discussion: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061269753) if we should escape env var references like this:

  ```
  conf-dir = "${HOME}/.config"
  ```

  I fear if we don't, users will be surprised when they try to set string
  options to literal values that happen to look like `${...}`. It would also be
  nice to have some mechanism for people to truly include env var references,
  though. Hopefully there's prior art in `pkgs.formats` we can pattern off of here.

There are other features that I don't think nixpkgs needs to support:

- Including other conf files. Justification: the nixpkgs module system already gives us a good mechanism for modular configuration.
  ```
  include(inc.conf)
  ```
- Appending to lists. Justification: the nixpkgs module system already gives us a good mechanism for modular configuration.
  ```
  delays = {145.12345, .6,42, 4.987e2}
  delays += {0.1, 0.2, 0.3}
  ```
- Optional quoting of strings. Justification: we can always quote strings.
  ```
  string-value = look-ma-no-quotes!
  ```
- Newline continuation characters. Justification: we can always continue long strings on a single line.
  ```
  directory = '/pub/dir with spaces/\
  more'       # continued on next line
  ```
- Various forms of commenting. Justification: we can put comments in our nix code that generates the libconfig instead.
- Various forms of representing integers: hex, octal, etc. Justification: we can always use the same (base 10) format for numbers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401565
