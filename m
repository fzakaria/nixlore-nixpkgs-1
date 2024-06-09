From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sonarr is missing zlib dependency
Date: Sun, 09 Jun 2024 20:49:12 +0000
Message-ID: <318621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318621
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to setup connection between Prowlarr and Sonarr test request fails with following error message
```
Unable to complete application test, cannot connect to Sonarr. HTTP request failed: [500:InternalServerError] [GET] at [http://localhost:8989/api/v3/indexer/schema]
```
and corresponding stacktrace in Sonarr log
```
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Diagnostics.ExceptionHandlerMiddleware.<Invoke>g__Awaited|6_0(ExceptionHandlerMiddleware middleware, HttpContext context, Task task)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Authentication.AuthenticationMiddleware.Invoke(HttpContext context)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Authorization.AuthorizationMiddleware.Invoke(HttpContext context)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Authorization.Policy.AuthorizationMiddlewareResultHandler.HandleAsync(RequestDelegate next, HttpContext context, AuthorizationPolicy policy, PolicyAuthorizationResult authorizeResult)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.ResponseCompression.ResponseCompressionMiddleware.InvokeCore(HttpContext context)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Sonarr.Http.Middleware.VersionMiddleware.InvokeAsync(HttpContext context) in ./Sonarr.Http/Middleware/VersionMiddleware.cs:line 29
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Sonarr.Http.Middleware.UrlBaseMiddleware.InvokeAsync(HttpContext context) in ./Sonarr.Http/Middleware/UrlBaseMiddleware.cs:line 27
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Sonarr.Http.Middleware.StartingUpMiddleware.InvokeAsync(HttpContext context) in ./Sonarr.Http/Middleware/StartingUpMiddleware.cs:line 38
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Sonarr.Http.Middleware.CacheHeaderMiddleware.InvokeAsync(HttpContext context) in ./Sonarr.Http/Middleware/CacheHeaderMiddleware.cs:line 33
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Sonarr.Http.Middleware.IfModifiedMiddleware.InvokeAsync(HttpContext context) in ./Sonarr.Http/Middleware/IfModifiedMiddleware.cs:line 41
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Sonarr.Http.Middleware.BufferingMiddleware.InvokeAsync(HttpContext context) in ./Sonarr.Http/Middleware/BufferingMiddleware.cs:line 28
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Routing.EndpointMiddleware.<Invoke>g__AwaitRequestTask|6_0(Endpoint endpoint, Task requestTask, ILogger logger)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeAsync>g__Awaited|17_0(ResourceInvoker invoker, Task task, IDisposable scope)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeAsync>g__Awaited|17_0(ResourceInvoker invoker, Task task, IDisposable scope)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeFilterPipelineAsync>g__Awaited|20_0(ResourceInvoker invoker, Task lastTask, State next, Scope scope, Object state, Boolean isCompleted)
Jun 09 20:28:06 niflheim NzbDrone[19935]: --- End of stack trace from previous location ---
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.InvokeResultFilters()
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.ResultNext[TFilter,TFilterAsync](State& next, Scope& scope, Object& state, Boolean& isCompleted)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.Rethrow(ResultExecutedContextSealed context)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeNextResultFilterAsync>g__Awaited|30_0[TFilter,TFilterAsync](ResourceInvoker invoker, Task lastTask, State next, Scope scope, Object state, Boolean isCompleted)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.Mvc.Formatters.SystemTextJsonOutputFormatter.WriteResponseBodyAsync(OutputFormatterWriteContext context, Encoding selectedEncoding)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at System.Text.Json.JsonSerializer.WriteStreamAsync[TValue](Stream utf8Json, TValue value, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at System.Text.Json.JsonSerializer.WriteStreamAsync[TValue](Stream utf8Json, TValue value, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at System.Text.Json.JsonSerializer.WriteStreamAsync[TValue](Stream utf8Json, TValue value, JsonTypeInfo jsonTypeInfo, CancellationToken cancellationToken)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.ResponseCompression.ResponseCompressionBody.WriteAsync(ReadOnlyMemory`1 buffer, CancellationToken cancellationToken)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.ResponseCompression.ResponseCompressionBody.OnWrite()
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Microsoft.AspNetCore.ResponseCompression.BrotliCompressionProvider.CreateStream(Stream outputStream)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at System.IO.Compression.BrotliStream..ctor(Stream stream, CompressionLevel compressionLevel, Boolean leaveOpen)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at System.IO.Compression.BrotliEncoder.SetQuality(Int32 quality)
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at System.IO.Compression.BrotliEncoder.InitializeEncoder()
Jun 09 20:28:06 niflheim NzbDrone[19935]:    at Interop.Brotli.BrotliEncoderCreateInstance(IntPtr allocFunc, IntPtr freeFunc, IntPtr opaque)
Jun 09 20:28:06 niflheim NzbDrone[19935]: [v4.0.5.1710] System.DllNotFoundException: Unable to load shared library 'libSystem.IO.Compression.Native' or one of its dependencies. In order to help diagnose loading problems, consider setting the LD_DEBUG environment variable: liblibSystem.IO.Compression.Native: cannot open shared object file: No such file or directory
Jun 09 20:28:06 niflheim NzbDrone[19935]: [Fatal] SonarrErrorPipeline: Request Failed. GET /api/v3/indexer/schema

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to Prowlarr Settings -> Apps
2. Try to add Sonarr application (or select existing one)
3. In application setup dialog enter correct parameter and press Test button

### Expected behavior
Test request completes successfully

### Notify maintainers
@fadenb @purcell

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318621
