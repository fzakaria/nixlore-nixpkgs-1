From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Tue, 05 Dec 2023 16:05:46 +0000
Message-ID: <272029.c1841100681@nixpkgs.nixlore.dev>
In-Reply-To: <272029@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#issuecomment-1841100681
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[OfBorg](https://logs.ofborg.org/logfile/nixos/nixpkgs.272029/5cc67407-6653-41e3-8172-a29317a4dab9) is unhappy, but at first inspection it's due to a Python doctest getting ConnectionReset:
```
================================== FAILURES ===================================
________________________ test_check_link_response_only _________________________

app = <SphinxTestApp buildername='linkcheck'>

    @pytest.mark.sphinx(
        'linkcheck', testroot='linkcheck', freshenv=True,
        confoverrides={'linkcheck_anchors': False})
    def test_check_link_response_only(app):
        with http_server(DefaultsHandler):
            app.build()
    
        # JSON output
        assert (app.outdir / 'output.json').exists()
        content = (app.outdir / 'output.json').read_text(encoding='utf8')
    
        rows = [json.loads(x) for x in content.splitlines()]
        rowsby = {row["uri"]: row for row in rows}
>       assert rowsby["http://localhost:7777/#top"]["status"] == "working"
E       AssertionError: assert 'broken' == 'working'
E         - working
E         + broken

tests/test_build_linkcheck.py:184: AssertionError
----------------------------- Captured stderr call -----------------------------
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD / HTTP/1.1" 200 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD / HTTP/1.1" 200 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD /image.png HTTP/1.1" 404 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "GET /image.png HTTP/1.1" 404 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD /anchor.html HTTP/1.1" 200 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD / HTTP/1.1" 200 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD /image2.png HTTP/1.1" 404 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD / HTTP/1.1" 200 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "GET /image2.png HTTP/1.1" 404 -
127.0.0.1 - - [05/Dec/2023 13:16:07] "HEAD / HTTP/1.1" 200 -
----------------------------------------
Exception occurred during processing of request from ('127.0.0.1', 34022)
Traceback (most recent call last):
  File "/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/socketserver.py", line 691, in process_request_thread
    self.finish_request(request, client_address)
  File "/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/socketserver.py", line 361, in finish_request
    self.RequestHandlerClass(request, client_address, self)
  File "/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/socketserver.py", line 755, in __init__
    self.handle()
  File "/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/http/server.py", line 438, in handle
    self.handle_one_request()
  File "/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/http/server.py", line 404, in handle_one_request
    self.raw_requestline = self.rfile.readline(65537)
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/480sm7i0dn11hf0lmx4wl4gk9w1k5s8r-python3-3.11.6/lib/python3.11/socket.py", line 706, in readinto
    return self._sock.recv_into(b)
           ^^^^^^^^^^^^^^^^^^^^^^^
ConnectionResetError: [Errno 104] Connection reset by peer
```
