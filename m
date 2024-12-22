From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] dpdk: 23.11 -> 23.11.3
Date: Sun, 22 Dec 2024 13:12:39 +0000
Message-ID: <366264.c2558452588@nixpkgs.nixlore.dev>
In-Reply-To: <366264@nixpkgs.nixlore.dev>
References: <366264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366264#issuecomment-2558452588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vpp seems to be a regression and fails with:
```
Traceback (most recent call last):
  File "/build/source/src/vpp-api/vapi/vapi_c_gen.py", line 1046, in <module>
    jsonparser = JsonParser(
                 ^^^^^^^^^^^
  File "/build/source/src/vpp-api/vapi/vapi_json_parser.py", line 398, in __init__
    self.parse_json_file(f)
  File "/build/source/src/vpp-api/vapi/vapi_json_parser.py", line 410, in parse_json_file
    j = json.load(f)
        ^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/json/__init__.py", line 293, in load
    return loads(fp.read(),
           ^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/json/__init__.py", line 346, in loads
    return _default_decoder.decode(s)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/json/decoder.py", line 337, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/json/decoder.py", line 355, in raw_decode
    raise JSONDecodeError("Expecting value", s, err.value) from None
json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
