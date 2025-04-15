From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 28.1 -> 29.0
Date: Tue, 15 Apr 2025 14:20:54 +0000
Message-ID: <398586.c2805376013@nixpkgs.nixlore.dev>
In-Reply-To: <398586@nixpkgs.nixlore.dev>
References: <398586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398586#issuecomment-2805376013
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For pkg `bitcoind`:
```
bitcoind> Configure summary
bitcoind> =================
bitcoind> Executables:
bitcoind>   bitcoind ............................ ON
bitcoind>   bitcoin-node (multiprocess) ......... OFF
bitcoind>   bitcoin-qt (GUI) .................... OFF
bitcoind>   bitcoin-gui (GUI, multiprocess) ..... OFF
bitcoind>   bitcoin-cli ......................... ON
bitcoind>   bitcoin-tx .......................... ON
bitcoind>   bitcoin-util ........................ ON
bitcoind>   bitcoin-wallet ...................... ON
bitcoind>   bitcoin-chainstate (experimental) ... OFF
bitcoind>   libbitcoinkernel (experimental) ..... OFF
bitcoind> Optional features:
bitcoind>   wallet support ...................... ON
bitcoind>    - descriptor wallets (SQLite) ...... ON
bitcoind>    - legacy wallets (Berkeley DB) ..... OFF
bitcoind>   external signer ..................... ON
bitcoind>   ZeroMQ .............................. OFF
bitcoind>   USDT tracing ........................ OFF
bitcoind>   QR code (GUI) ....................... OFF
bitcoind>   DBus (GUI, Linux only) .............. OFF
bitcoind> Tests:
bitcoind>   test_bitcoin ........................ ON
bitcoind>   test_bitcoin-qt ..................... OFF
bitcoind>   bench_bitcoin ....................... FALSE
bitcoind>   fuzz binary ......................... OFF
```

For pkg `bitcoin` (with GUI):

```
bitcoin> Configure summary
bitcoin> =================
bitcoin> Executables:
bitcoin>   bitcoind ............................ ON
bitcoin>   bitcoin-node (multiprocess) ......... OFF
bitcoin>   bitcoin-qt (GUI) .................... TRUE
bitcoin>   bitcoin-gui (GUI, multiprocess) ..... OFF
bitcoin>   bitcoin-cli ......................... ON
bitcoin>   bitcoin-tx .......................... ON
bitcoin>   bitcoin-util ........................ ON
bitcoin>   bitcoin-wallet ...................... ON
bitcoin>   bitcoin-chainstate (experimental) ... OFF
bitcoin>   libbitcoinkernel (experimental) ..... OFF
bitcoin> Optional features:
bitcoin>   wallet support ...................... ON
bitcoin>    - descriptor wallets (SQLite) ...... ON
bitcoin>    - legacy wallets (Berkeley DB) ..... OFF
bitcoin>   external signer ..................... ON
bitcoin>   ZeroMQ .............................. OFF
bitcoin>   USDT tracing ........................ OFF
bitcoin>   QR code (GUI) ....................... ON
bitcoin>   DBus (GUI, Linux only) .............. ON
bitcoin> Tests:
bitcoin>   test_bitcoin ........................ ON
bitcoin>   test_bitcoin-qt ..................... ON
bitcoin>   bench_bitcoin ....................... FALSE
bitcoin>   fuzz binary ......................... OFF
```

ZMQ and legacy wallet support (Berkeley DB) seems to be missing. Could possibly add `-DWITH_USDT=ON` too as it's included in upstream release builds, but not as important I think.
