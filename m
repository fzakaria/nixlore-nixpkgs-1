From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: 1.1.0-unstable-2024-01-15 -> 1.3.0
Date: Mon, 10 Feb 2025 22:37:55 +0000
Message-ID: <371296.c2649415064@nixpkgs.nixlore.dev>
In-Reply-To: <371296@nixpkgs.nixlore.dev>
References: <371296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371296#issuecomment-2649415064
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to confirm that using the upstream `impacket` indeed resolves this issue, here is a screenshot of a nix-shell with the changes running the commands from before:
![image](https://github.com/user-attachments/assets/4f30b626-bf3a-4b46-a46f-7d36e6704b7a)

The IP address in the second command is a box from HTB Academy that is a Samba server.

Im adding this comment instead of directly opening a PR because I've encountered another error that seems to be unrelated:

```
       > =========================== short test summary info ============================
       > FAILED tests/test_compile.py::Asn1ToolsCompileTest::test_missing_parameterized_value - IndexError: string index out of range
       > FAILED tests/test_command_line.py::Asn1ToolsCommandLineTest::test_command_line_generate_c_source_oer - IndexError: string index out of range
       > FAILED tests/test_codecs_consistency.py::Asn1ToolsCodecsConsistencyTest::test_c_source - IndexError: string index out of range
       > FAILED tests/test_oer.py::Asn1ToolsOerTest::test_c_source - IndexError: string index out of range
       > FAILED tests/test_command_line.py::Asn1ToolsCommandLineTest::test_command_line_generate_c_source_uper - SystemExit: error: string index out of range
       > FAILED tests/test_parse.py::Asn1ToolsParseTest::test_parse_parameterization - IndexError: string index out of range
       > FAILED tests/test_command_line.py::Asn1ToolsCommandLineTest::test_command_line_generate_rust_source_uper - SystemExit: error: string index out of range
       > ======================== 7 failed, 465 passed in 4.91s =========================
```

The tests from asn1tools are failing, I tested my changes overriding the asn1tools `doCheck` to false, but am not sure if this is acceptable or desirable. I was not able to track the problem but maybe it is coming from upstream? (see https://github.com/eerimoq/asn1tools/issues/191), so looking for some guidance on this one!
