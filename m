From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Sat, 28 Dec 2024 23:35:36 +0000
Message-ID: <368929.c2564557339@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2564557339
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my discovery notes on github.com/getAlby/[glalby-go](https://github.com/getAlby/glalby-go) which provides Go bindings for Greenlight.

repository at a glance: 

```
.
├── glalby
│   ├── aarch64-unknown-linux-gnu
│   │   └── libglalby_bindings.so
│   ├── arm-unknown-linux-gnueabihf
│   │   └── libglalby_bindings.so
│   ├── cgo.go
│   ├── glalby.c
│   ├── glalby.go
│   ├── glalby.h
│   ├── universal-macos
│   │   └── libglalby_bindings.dylib
│   ├── x86_64-pc-windows-gnu
│   │   └── glalby_bindings.dll
│   ├── x86_64-pc-windows-msvc
│   │   └── glalby_bindings.dll
│   └── x86_64-unknown-linux-gnu
│       └── libglalby_bindings.so
├── go.mod
└── README.md

8 directories, 12 files
```

The repository structure includes pre-compiled shared libraries (.so, .dll, .dylib) for different architectures and operating systems.
The `cgo.go` file sets up the necessary CGo directives to link against these pre-compiled libraries based on the target platform.
The `glalby.c` and `glalby.h` files provide the C interface to the Rust library.
The `glalby.go` file contains the Go code that wraps the C interface, making it usable from Go.


In github.com/getAlby/hub the glalby package is imported as follows

`lnclient/greenlight/greenlight.go`:

```
package greenlight

import (
	"context"
	"errors"
	"log"
	"math/rand"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"time"

	//"github.com/getAlby/hub/glalby" // for local development only

	"github.com/getAlby/glalby-go/glalby"
	decodepay "github.com/nbd-wtf/ln-decodepay"
	"github.com/sirupsen/logrus"

	"github.com/getAlby/hub/config"
	"github.com/getAlby/hub/lnclient"
	"github.com/getAlby/hub/logger"
)

...
```
