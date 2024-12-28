From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Sat, 28 Dec 2024 22:29:26 +0000
Message-ID: <368929.c2564520858@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2564520858
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are my discovery notes on github.com/breez/[breez-sdk-go](https://github.com/breez/breez-sdk-go)

repository at a glance: 

```
.
├── breez_sdk
│   ├── breez_sdk.go
│   ├── cgo.go
│   └── lib
...
│       ├── linux-aarch64
│       │   ├── dummy.go
│       │   └── libbreez_sdk_bindings.so
│       ├── linux-amd64
│       │   ├── dummy.go
│       │   └── libbreez_sdk_bindings.so
...
├── go.mod
├── LICENSE
└── README.md

12 directories, 28 files
```

The repository structure includes pre-compiled shared libraries (.so, .dll, .dylib) for different architectures and operating systems.
The `cgo.go` file sets up the necessary CGo directives to link against these pre-compiled libraries based on the target platform.
The `breez_sdk.go` file contains the Go code that wraps the C interface, making it usable from Go.

In github.com/getAlby/hub the breez_sdk package is imported as follows

`lnclient/breez/breez.go`:

```
//go:build !skip_breez

package breez

import (
	"context"
	"encoding/hex"
	"errors"
	"log"
	"os"
	"path/filepath"
	"strings"
	"time"

	"github.com/breez/breez-sdk-go/breez_sdk"
	decodepay "github.com/nbd-wtf/ln-decodepay"
	"github.com/sirupsen/logrus"

	"github.com/getAlby/hub/lnclient"
	"github.com/getAlby/hub/logger"
)
...
```
