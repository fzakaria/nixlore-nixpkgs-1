From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapysdr: fix searchPath
Date: Thu, 20 Feb 2025 04:37:57 +0000
Message-ID: <383264.c2670445130@nixpkgs.nixlore.dev>
In-Reply-To: <383264@nixpkgs.nixlore.dev>
References: <383264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383264#issuecomment-2670445130
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trunk-recorder fails with

```
/build/source/plugins/simplestream/simplestream.cc:231: error: 'from_string' is not a member of 'boost::asio::ip::address'
  231 |         stream.tcp_socket->connect(ip::tcp::endpoint( boost::asio::ip::address::from_string(stream.address), stream.port ));
make[2]: *** [plugins/stat_socket/CMakeFiles/stat_socket.dir/build.make:79: plugins/stat_socket/CMakeFiles/stat_socket.dir/stat_socket.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:494: plugins/stat_socket/CMakeFiles/stat_socket.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

but it looks unrelated.
